create index halodb.idx_mir_dev_ukab_id_num_delete_log_session_id on
    halodb.mir_dev_ukab_id_num_delete_log (
        session_id
    );


-- sqlcl_snapshot {"hash":"8c6ff81a2654a039c5395af63b2dddc2d8469ed4","type":"INDEX","name":"IDX_MIR_DEV_UKAB_ID_NUM_DELETE_LOG_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_DEV_UKAB_ID_NUM_DELETE_LOG_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_DEV_UKAB_ID_NUM_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}