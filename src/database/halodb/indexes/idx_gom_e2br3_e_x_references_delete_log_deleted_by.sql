create index halodb.idx_gom_e2br3_e_x_references_delete_log_deleted_by on
    halodb.gom_e2br3_e_x_references_delete_log (
        deleted_by
    );


-- sqlcl_snapshot {"hash":"87af0646d47df20e65586d5da05df2ecf3b56874","type":"INDEX","name":"IDX_GOM_E2BR3_E_X_REFERENCES_DELETE_LOG_DELETED_BY","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_E2BR3_E_X_REFERENCES_DELETE_LOG_DELETED_BY</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_E_X_REFERENCES_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_BY</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}