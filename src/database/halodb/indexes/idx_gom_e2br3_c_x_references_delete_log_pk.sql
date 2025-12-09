create index halodb.idx_gom_e2br3_c_x_references_delete_log_pk on
    halodb.gom_e2br3_c_x_references_delete_log (
        gom_e2br3_c_x_references_id
    );


-- sqlcl_snapshot {"hash":"816c26319538cb30ce4b02871c51e7a80052369f","type":"INDEX","name":"IDX_GOM_E2BR3_C_X_REFERENCES_DELETE_LOG_PK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_E2BR3_C_X_REFERENCES_DELETE_LOG_PK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_C_X_REFERENCES_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>GOM_E2BR3_C_X_REFERENCES_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}