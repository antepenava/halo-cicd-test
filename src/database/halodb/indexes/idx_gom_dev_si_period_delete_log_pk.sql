create index halodb.idx_gom_dev_si_period_delete_log_pk on
    halodb.gom_dev_si_period_delete_log (
        gom_dev_si_period_id
    );


-- sqlcl_snapshot {"hash":"5d616be357e72184cf9f9d691ea7488b69c71a3c","type":"INDEX","name":"IDX_GOM_DEV_SI_PERIOD_DELETE_LOG_PK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_DEV_SI_PERIOD_DELETE_LOG_PK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_DEV_SI_PERIOD_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>GOM_DEV_SI_PERIOD_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}