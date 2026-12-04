//
//  AdjustTestModule.java
//  Adjust SDK
//
//  Created by Uglješa Erceg (@uerceg) on 30th July 2018.
//  Copyright © 2018-Present Adjust GmbH. All rights reserved.
//

package ti.adjust.test;

import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicInteger;
import android.app.Activity;
import org.json.JSONException;
import org.json.JSONObject;
import org.appcelerator.kroll.KrollFunction;
import org.appcelerator.kroll.KrollModule;
import org.appcelerator.kroll.annotations.Kroll;
import org.appcelerator.titanium.TiApplication;
import com.adjust.test.ICommandRawJsonListener;
import com.adjust.test.IOnExitListener;
import com.adjust.test.TestLibrary;
import com.adjust.test_options.TestConnectionOptions;

@Kroll.module(name="AdjustTest", id="ti.adjust.test")
public class AdjustTestModule extends KrollModule implements ICommandRawJsonListener {
    private TestLibrary testLibrary;
    private KrollFunction commandCallback;
    private final AtomicInteger order = new AtomicInteger(0);
    private final List<String> selectedTests = new ArrayList<String>();
    private final List<String> selectedTestDirs = new ArrayList<String>();

    public AdjustTestModule() {
        super();
    }

    // Commands from the test server can arrive out of order on the JavaScript side,
    // so each one gets a sequence number which the command executor schedules by.
    @Override
    public void executeCommand(String json) {
        if (commandCallback == null) {
            return;
        }
        try {
            JSONObject command = new JSONObject(json);
            command.put("order", order.getAndIncrement());
            commandCallback.callAsync(getKrollObject(), new Object[] { command.toString() });
        } catch (JSONException e) {
            e.printStackTrace();
        }
    }

    @Kroll.method
    public void startTestSession(String baseUrl, String controlUrl, String clientSdk, KrollFunction callback) {
        commandCallback = callback;
        order.set(0);
        testLibrary = new TestLibrary(baseUrl, controlUrl, TiApplication.getInstance().getApplicationContext(), this);
        testLibrary.setOnExitListener(new IOnExitListener() {
            @Override
            public void onExit() {
                closeActivities();
            }
        });
        for (String test : selectedTests) {
            testLibrary.addTest(test);
        }
        for (String testDir : selectedTestDirs) {
            testLibrary.addTestDirectory(testDir);
        }
        testLibrary.startTestSession(clientSdk);
    }

    // The test library ends the process when the session ends. Titanium keeps its root activity
    // below the window activity, so Android would start that one again and the app would start
    // a new test session. Closing all activities first leaves nothing to start again.
    private void closeActivities() {
        final Activity activity = TiApplication.getAppRootOrCurrentActivity();
        if (activity == null) {
            return;
        }
        final CountDownLatch closed = new CountDownLatch(1);
        activity.runOnUiThread(new Runnable() {
            @Override
            public void run() {
                activity.finishAffinity();
                closed.countDown();
            }
        });
        try {
            closed.await(2, TimeUnit.SECONDS);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }
    }

    @Kroll.method
    public void addTest(String test) {
        selectedTests.add(test);
    }

    @Kroll.method
    public void addTestDirectory(String testDir) {
        selectedTestDirs.add(testDir);
    }

    @Kroll.method
    public void addInfoToSend(String key, String value) {
        if (testLibrary != null) {
            testLibrary.addInfoToSend(key, value);
        }
    }

    @Kroll.method
    public void sendInfoToServer(String basePath) {
        if (testLibrary != null) {
            testLibrary.sendInfoToServer(basePath);
        }
    }

    @Kroll.method
    public void setTestConnectionOptions() {
        TestConnectionOptions.setTestConnectionOptions();
    }
}
