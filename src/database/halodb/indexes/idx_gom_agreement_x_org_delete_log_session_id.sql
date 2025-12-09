create index halodb.idx_gom_agreement_x_org_delete_log_session_id on
    halodb.gom_agreement_x_org_delete_log (
        session_id
    );


-- sqlcl_snapshot {"hash":"518fb2808e3f62eff98eff39c399547cd803d053","type":"INDEX","name":"IDX_GOM_AGREEMENT_X_ORG_DELETE_LOG_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_AGREEMENT_X_ORG_DELETE_LOG_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_AGREEMENT_X_ORG_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}