create index halodb.idx_gom_agreement_x_org_delete_log_deleted_rowid on
    halodb.gom_agreement_x_org_delete_log (
        deleted_rowid
    );


-- sqlcl_snapshot {"hash":"481147640847d88edd07a73d85f7d0af4c72bd6a","type":"INDEX","name":"IDX_GOM_AGREEMENT_X_ORG_DELETE_LOG_DELETED_ROWID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_AGREEMENT_X_ORG_DELETE_LOG_DELETED_ROWID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_AGREEMENT_X_ORG_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_ROWID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}