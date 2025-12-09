create index halodb.idx_mir_psr_participating_country_delete_log_session_id on
    halodb.mir_psr_participating_country_delete_log (
        session_id
    );


-- sqlcl_snapshot {"hash":"cf5c4c356942390302c2230ceb35e898fe402986","type":"INDEX","name":"IDX_MIR_PSR_PARTICIPATING_COUNTRY_DELETE_LOG_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_PSR_PARTICIPATING_COUNTRY_DELETE_LOG_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_PSR_PARTICIPATING_COUNTRY_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}