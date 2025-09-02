abstract  class InternetConnectivityState{}
//--- Intial state
class InternetIntialState extends InternetConnectivityState{}
//---call while internet connected
class InternetAvailableState extends InternetConnectivityState{}
// ---- call while internet not present
class InternetNotAvailableState extends InternetConnectivityState{}
