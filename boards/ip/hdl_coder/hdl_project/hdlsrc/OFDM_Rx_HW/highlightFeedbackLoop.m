open_system('OFDM_Rx_HW');
open_system('gm_OFDM_Rx_HW');
cs.HiliteType = 'user2';
cs.ForegroundColor = 'black';
cs.BackgroundColor = 'gray';
set_param(0, 'HiliteAncestorsData', cs);
hilite_system('gm_OFDM_Rx_HW/OFDMRx/PhaseTracking_1/DataArrange/dataValidGen', 'user2');
hilite_system('OFDM_Rx_HW/OFDMRx/PhaseTracking_1/DataArrange/dataValidGen', 'user2');
