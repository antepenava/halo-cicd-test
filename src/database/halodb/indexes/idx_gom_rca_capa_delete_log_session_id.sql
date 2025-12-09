create index halodb.idx_gom_rca_capa_delete_log_session_id on
    halodb.gom_rca_capa_delete_log (
        session_id
    );


-- sqlcl_snapshot {"hash":"697fb20491c2ea6d0e2806c4d62278650c45f3c1","type":"INDEX","name":"IDX_GOM_RCA_CAPA_DELETE_LOG_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_RCA_CAPA_DELETE_LOG_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_RCA_CAPA_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}