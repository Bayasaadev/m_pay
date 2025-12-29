4.4 API Reference
This section details the core APIs provided by the QPOS SDK, categorized by function. Before reviewing the API specifications, please refer to the transaction flow chart below to better understand the process for app implementation.

4.4.1 Connection APIs
These APIs are used to initialize, connect, and disconnect QPOS devices (supports UART, Bluetooth, BLE, and USB communication modes).
1. getInstance
- Signature 
QPOSService getInstance(Context ctx, CommunicationMode mode)
- Inputs
Ctx: context
Mode: CommunicationMode.UART/BLUETOOTH/BLUETOOTH_BLE/USB_OTG_CDC_ACM
- Outputs
Return the QPOSService instance
- Usage Example 
QPOSService pos = QPOSService.getInstance(context, CommunicationMode.UART)

2. initListener
- Signature 
void initListener(Handler handler, QPOSServiceListener listener)
- Inputs
handler: The handler to perform UI operation
listener: An instance of QPOSServiceListener
- Outputs 
None

3. scanQPos2Mode
- Signature 
boolean scanQPos2Mode(Context context, long time)
- Inputs
context: context instance
time: the timeout for scan device
- Outputs 
None

4. stopScanQPos2Mode
- Signature 
Void stopScanQPos2Mode()
- Inputs 
None
- Outputs 
None

5. connectBluetoothDevice
- Signature
boolean connectBluetoothDevice(boolean auto, int bondtime, String blueToothAddress)
- Inputs
auto: if is true,can pair the device automatically, else is false, need pair the device manually
bondtime: the bluetooth bond time
blueToothAddress: device bluetooth mac address
- Outputs 
None
- Callback 
onRequestQposConnected

6. disconnectBT
- Signature 
void disconnectBT()
- Inputs 
None
- Outputs 
None
- Callback 
onRequestQposDisconnected

7. startScanQposBLE
- Signature 
void startScanQposBLE(nt timeout)
- Inputs 
timeout: the timeout for scan device
- Outputs 
None

8. stopScanQposBLE
- Signature 
void stopScanQposBLE()
- Inputs 
None
- Outputs 
None

9. connectBLE
- Signature 
boolean connectBLE(String blueToothAddress)
- Inputs 
blueToothAddress: device bluetooth mac address
- Outputs
None
- Callback 
onRequestQposConnected

10. disconnectBLE
- Signature 
void disconnectBLE()
- Inputs 
None
- Outputs 
None
- Callback 
onRequestQposDisconnected

11. openUsb
- Signature 
void openUsb()
- Inputs 
None
- Outputs 
None
- Callback 
onRequestQposConnected

12. closeUsb
- Signature 
void closeUsb()
- Inputs 
None
- Outputs 
None
- Callback 
onRequestQposDisconnected

4.5 Delegate Methods Reference
Delegate methods (callbacks) are triggered by the SDK to notify the application of event status(e.g. connection results, key update results). All callbacks are implemented via the `QPOSServiceListener` interface.

4.5.1 Connection Callbacks 
These callbacks notify the application of device connection/disconnection status.

1. onRequestQposConnected
- Signature 
void onRequestQposConnected ()
- Inputs 
None
- Outputs 
None
- Description 
Callback of connected success

2. onRequestQposDisconnected
- Signature 
void onRequestQposDisconnected()
- Inputs 
None
- Outputs 
None
- Description 
Callback of disconnect

3. onRequestNoQposDetected
- Signature 
void onRequestNoQposDetected()
- Inputs 
None
- Outputs 
None
- Description 
Callback of connected fail

I left Transaction APIs, EMV Configuration APIs, Key Management APIs, Firmware Update APIs, Device Information APIs and their relate callbacks for now. Because i want to test the connection first.









Here is the transaction related APIs in QPOS Android SDK Integration Guide

4.4.2 Transaction APIs
Provides relevant APIs for executing transactions and details the involved transaction processes.
Below is a specific list of APIs:
API Methods | Description
1. setCardTradeMode(CardTradeMode cardTradeMode) | Set the card reading mode allowed by the device
2. doTrade(int timeout) | Send the command as swiping/inserting/tapping card to POS.
3. setAmount(String amount, String cashbackAmount, String currencyCode, TransactionType transactionType) | Set the amount and transaction type required for EMV transaction
4. cancelSetAmount() | Cancel the process about setting amount
5. sendTime(String terminalTime) | Send current time.
6. doEmvApp(EmvOption emvOption) | Send the command as executing the EMV transaction flow to POS
7. selectEmvApp(int index) | Select one application of the application list returned from EMV kernel, then set the application ID to EMV kernel
8. cancelSelectEmvApp() | Cancel the process about setting the application
9. sendPin(byte[] pin) | Input the pin to CR100
10. sendCvmPin(String pin, boolean isEncrypted) | Input the cipher pinblock on the client app side to CR100
11. cancelPin() | Set cancel input pin to CR100       
12. pinMapSync(String datas, int timeout) | Send the pin keyboard datas to Smart Device for pin input
13. sendOnlineProcessResult(String tlv) | Send the received online processing result to POS
14. getNFCBatchData() | Obtain the tlv data of NFC

1. setCardTradeMode
- Signature 
void setCardTradeMode(CardTradeMode cardTradeMode)
- Inputs
cardTradeMode: CardTradeMode .ONLY_INSERT_CARD, ONLY_SWIPE_CARD,
TAP_INSERT_CARD, TAP_INSERT_CARD_NOTUP, SWIPE_TAP_INSERT_CARD,
UNALLOWED_LOW_TRADE, SWIPE_INSERT_CARD,
SWIPE_TAP_INSERT_CARD_UNALLOWED_LOW_TRADE,
SWIPE_TAP_INSERT_CARD_NOTUP_UNALLOWED_LOW_TRADE,
ONLY_TAP_CARD,ONLY_TAP_CARD_QF, SWIPE_TAP_INSERT_CARD_NOTUP,
SWIPE_TAP_INSERT_CARD_DOWN,
SWIPE_INSERT_CARD_UNALLOWED_LOW_TRADE,
SWIPE_TAP_INSERT_CARD_UNALLOWED_LOW_TRADE_NEW,
ONLY_INSERT_CARD_NOPIN,
SWIPE_TAP_INSERT_CARD_NOTUP_DELAY
- Outputs
None
- Usage Example
pos.setCardTradeMode(CardTradeMode.TAP_INSERT_CARD);
2. doTrade
- Signature 
void doTrade(int timeout)
- Inputs 
timeout: timeout of trade
- Outputs 
None
- Callback 
onDoTradeResult
- Usage Example 
pos.doTrade(60);
3. setAmount
- Signature
void setAmount(String amount, String cashbackAmount, String currencyCode, TransactionType transactionType)
- Inputs
amount: how much money in cents
cashbackAmount: cashback amount in cents
currencyCode: currency code, like RMB is 156
transactionType: TransactionType.GOODS, SERVICES, CASH, CASHBACK,
PURCHASE_REFUND, INQUIRY, TRANSFER, ADMIN, CASHDEPOSIT, PAYMENT,
PBOCLOG, SALE, PREAUTH, ECQ_DESIGNATED_LOAD,
ECQ_UNDESIGNATED_LOAD, ECQ_CASH_LOAD, ECQ_CASH_LOAD_VOID,
ECQ_INQUIRE_LOG, REFUND, UPDATE_PIN, SALES_NEW,
NON_LEGACY_MONEY_ADD, LEGACY_MONEY_ADD, BALANCE_UPDATE,
MINI_STATEMENT, CUSTOMIZE, BALANCE
- Outputs 
None
- Callback 
onRequestSetAmount
- Usage Example
pos.setAmount(“1000”, “”, "156",TransactionType.GOODS);
4. cancelSetAmount
- Signature 
void cancelSetAmount()
- Inputs 
None
- Outputs 
None
- Callback 
onRequestSetAmount
- Usage Example 
pos.cancelSetAmount();
5. sendTime
- Signature 
void sendTime(String terminalTime)
- Inputs 
terminalTime: current trade time (format: yyyyMMddHHmmss)
- Outputs 
None
- Callback 
onRequestTime
- Usage Example 
pos.sendTime("20210228192610");
6. doEmvApp
- Signature 
void doEmvApp(EmvOption emvOption) 
- Inputs
emvOption:
EmvOption.START,START_WITH_FORCE_ONLINE,START_WITH_FORCE_PIN,
START_WITH_FORCE_ONLINE_FORCE_PIN,
START_WITH_RETURN_ICC_CARD_NUMBER,
START_WITH_FORCE_ONLINE_RETURN_ICC_CARD_NUMBER,
START_WITH_FORCE_PIN_RETURN_ICC_CARD_NUMBER,
START_WITH_FORCE_ONLINE_FORCE_PIN_RETURN_ICC_CARD_NUMBER, 
- Outputs
None
- Callback
None
- Usage Example 
pos.doEmvApp(EmvOption.START);
7. selectEmvApp
- Signature 
void selectEmvApp(int index)
- Inputs 
index: selectEmvApp
- Outputs 
None
- Callback 
onRequestSelectEmvApp
- Usage Example 
pos.selectEmvApp(1);
8. cancelSelectEmvApp
- Signature 
void cancelSelectEmvApp()
- Inputs 
None
- Outputs 
None
- Callback 
onRequestSelectEmvApp
- Usage Example
pos.cancelSelectEmvApp();
9. sendPin
- Signature 
void sendPin(byte[] pin)
- Inputs 
pin: pin code length just allow 4-12
- Outputs 
None
- Callback 
onRequestSetPin
- Usage Example 
pos.sendPin("123456".getBytes());
10. sendCvmPin
- Signature 
void sendCvmPin(String pin, boolean isEncrypted)
- Inputs
pin: this pinblock should be the ISO format-4 pinblock which meets the SPOC protocol
isEncrypted: whether the pin is encrypted
- Outputs 
None
- Callback 
onRequestSetPin
- Usage Example
String pinBlock = buildCvmPinBlock(pos.getEncryptData(), newPin);// build
the ISO format4 pin block
pos.sendCvmPin(pinBlock, true);
11. cancelPin
- Signature 
void cancelPin()
- Inputs 
None
- Outputs 
None
- Callback 
onRequestSetPin
- Usage Example
pos.cancelPin();
12. pinMapSync
- Signature 
void pinMapSync(String datas, int timeout)
- Inputs
datas: the string of keyboard pin coordinate position
timeout: timout of pin input
- Outputs 
None
- Callback 
onQposRequestPinResult
- Usage Example 
pos.pinMapSync(value,30);
13. sendOnlineProcessResult
- Signature 
void sendOnlineProcessResult(String tlv)
- Inputs 
tlv: online processing result
- Outputs 
None
- Callback 
onRequestOnlineProcess
- Usage Example
pos.sendOnlineProcessResult(“8A023030”);
14. getNFCBatchData
- Signature 
Hashtable<String, String> getNFCBatchData()
- Inputs 
None
- Outputs 
Return the TLV data of NFC
- Callback 
None
- Usage Example
Hashtable<String, String> data = pos.getNFCBatchData();

4.4.3 EMV Configuration APIs
The following describes the emv config update interface in detail.
API Methods | Description
1. updateEMVConfigByXml(String xmlContent) | Update the emv config

1. updateEMVConfigByXml
- Signature 
void updateEMVConfigByXml(String xmlContent)
- Inputs 
xmlContent: parse EMV configuration file in xml format to get string
- Outputs 
None
- Callback 
onReturnCustomConfigResult
- Usage Example
pos.updateEMVConfigByXml(new String(FileUtils.readAssetsLine("emv_profile_tlv.xml”)));

4.4.4 Key Management APIs
These APIs are used to update encryption keys (e.g., Master Key, Work Key, IPEK) on the QPOS device, ensuring transaction security.
API Methods | Description       
1. updateKeyByTR_31(int keyIndex, String keyBlock) | Update the device key according analysis the TR31 keyblock

1. updateKeyByTR_31
- Signature 
updateKeyByTR_31(int keyIndex, String keyBlock)
- Inputs
keyIndex: new key index, from 0 start
keyBlock: TR31 keybolck
- Outputs 
None
- Callback 
onReturnUpdateKeyByTR_31Result
- Example
pos.updateKeyByTR_31(0,"B0080B1TX00E00007ADC3F4EC9DEC96726CAB25032AC86B71581429795F43E2B6B5DBCD646FE8F3A");

4.4.5 Firmware Update APIs
These APIs are used to update the firmware of the QPOS device, ensuring compatibility with new features and security patches.
1. updatePosFirmware
- Signature 
int updatePosFirmware(byte[] data, String deviceAddress)
- Inputs
data: the firmware asc file datas.
deviceAddress: deevice address, like bluetooth connection, need input the
device bluetooth mac address, other connection method, can input “”.
- Outputs 
Return int value,
- Description 
Update the device firmware: -1 means error, 0 means can update.
- Callback 
onUpdatePosFirmwareResult
2. getUpdateProgress
- Signature 
int getUpdateProgress()
- Inputs 
None
- Outputs 
Return the firmware update progress integer value
- Description
Get the device firmware update progress. And it should be called in the child
thread so that avoid to block the main thread.

4.5.2 Transaction Callbacks 
1. onRequestSetAmount
- Signature 
void onRequestSetAmount()
- Inputs 
None
- Outputs 
None
- Description 
Callback of setAmount
2. onRequestTime
- Signature 
void onRequestTime()
- Inputs 
None
- Outputs 
None
- Description 
Callback method of request user to set time
3. onRequestSelectEmvApp
- Signature 
void onRequestSelectEmvApp(ArrayList<String> appList)
- Inputs 
appList: the emv applications list
- Outputs 
None
- Description 
Callback method of request user to select emv app
4. onDoTradeResult
- Signature
void onDoTradeResult( DoTradeResult result,Hashtable<String, String> decodeData)
- Inputs
result: DoTradeResult.NONE, MCR, ICC, NOT_ICC, BAD_SWIPE,
NO_RESPONSE, NO_UPDATE_WORK_KEY, NFC_ONLINE, NFC_OFFLINE,
NFC_DECLINED, TRY_ANOTHER_INTERFACE, CARD_NOT_SUPPORT,
PLS_SEE_PHONE, REQUEST_ONLINE
decodeData: the transaction data
- Outputs 
None
- Description 
Callback of track data response
5. onRequestSetPin
- Signature 
void onRequestSetPin()
- Inputs 
None
- Outputs 
None
- Description 
Callback of sendPin()/sendCvmPin(), this is used for CR100
6. onRequestSetPin
- Signature 
void onRequestSetPin(boolean isOfflinePin, int tryNum)
- Inputs
isOfflinePin: true or false to describe whether PIN is offline PIN
tryNum: remaining input times for offline pin
- Outputs
None
- Description 
This is used to prompt user entry PIN on pinpad of D70
7. onQposRequestPinResult
- Signature 
void onQposRequestPinResult(List<String> dataList, int offlineTime)
- Inputs
dataList: the random number value list returned by POS
offlineTime: remaining input times for offline pin
- Outputs 
None
- Description
This is used for smart POS to let app draw the keyboard and send key
position to POS. The callback of pinMapSync().
8. onReturnGetPinInputResult
- Signature 
void onReturnGetPinInputResult(int num, PinError error, int minLen, int maxLen)
- Inputs
num: the num is the counter of your pin input
error: The PIN input result or error status returned by the device.
PinError:
OK: Operation successful
TOO_LONG_MAX: PIN length exceeds maximum limit
TOO_SHORT_ZERO: PIN length is too short (restricted by zero)
TOO_SHORT_MIN: PIN length is too short (below minimum limit)
minLen: The minimum allowed PIN length supported by the device.
maxLen: The maximum allowed PIN length supported by the device.
- Outputs 
None
- Description 
This is used for smart POS to return the number of pin inputs
9. onRequestOnlineProcess
- Signature 
void onRequestOnlineProcess(String tlv)
- Inputs 
tlv: contains the tag-length-value data structure returned by the EMV kernel
- Outputs 
None
- Description
EMV kernel request the online handler, should send the results back to EMV kernel by sendOnlineProcessResult()
10. onRequestTransactionResult
- Signature 
void onRequestTransactionResult(TransactionResult transactionResult)
- Inputs
transactionResult: TransactionResult.APPROVED, TERMINATED, DECLINED,
CANCEL, CAPK_FAIL, NOT_ICC, SELECT_APP_FAIL, DEVICE_ERROR,
CARD_NOT_SUPPORTED, MISSING_MANDATORY_DATA,
CARD_BLOCKED_OR_NO_EMV_APPS, INVALID_ICC_DATA, FALLBACK,
NFC_TERMINATED, CARD_REMOVED, TRADE_LOG_FULL,
TRANSACTION_NOT_ALLOWED_AMOUNT_EXCEED,
CONTACTLESS_TRANSACTION_NOT_ALLOW, TRANS_TOKEN_INVALID,
CARD_BLOCKED, APP_BLOCKED, MULTIPLE_CARDS
- Outputs 
None
- Description 
Transaction response
11. onRequestBatchData
- Signature 
void onRequestBatchData(String tlv)
- Inputs 
tlv: contains the tag-length-value data structure returned by the EMV kernel
- Outputs 
None
- Description
Response of ICC transactions: when the transaction is finished. The batch data will be returned to the application
12. onReturnReversalData
- Signature 
void onReturnReversalData(String tlv)
- Inputs 
tlv: contains the tag-length-value data structure returned by the EMV kernel
- Outputs 
None
- Description 
ICC card reversal data response
13. onEmvICCExceptionData
- Signature 
void onEmvICCExceptionData(String tlv)
- Inputs 
tlv: contains the tag-length-value data structure returned by the EMV kernel
- Outputs 
None
- Description 
Emv ICC Exception response

4.5.3 EMV Configuration Callbacks
1. onReturnCustomConfigResult
- Signature 
void onReturnCustomConfigResult(boolean isSuccess, String result)
- Inputs
isSuccess: result of the emv update
result: if update failed, it will return the specific error reasons
- Outputs
None
- Description 
Callback of updateEMVConfigByXml()

4.5.4 Key Management Callbacks
These callbacks notify the application of key update status.
1. onReturnUpdateKeyByTR_31Result
- Signature 
void onReturnUpdateKeyByTR_31Result(boolean result)
- Inputs 
result: true– update key success, false – update key failure
- Outputs 
None
- Description 
Callback of updateKeyByTR_31()

4.5.5 Firmware Update Callbacks
1. onUpdatePosFirmwareResult
- Signature 
void onUpdatePosFirmwareResult(UpdateInformationResult result)
- Inputs
result: update success, return UPDATE_SUCCESS；
Update failed, return UPDATE_FAIL；
Update firmware package is worng, return UPDATE_PACKET_VEFIRY_ERROR
- Outputs 
None
- Description 
Callback of updatePosFirmware()


