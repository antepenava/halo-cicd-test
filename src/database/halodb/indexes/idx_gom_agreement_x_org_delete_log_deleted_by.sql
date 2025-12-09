create index halodb.idx_gom_agreement_x_org_delete_log_deleted_by on
    halodb.gom_agreement_x_org_delete_log (
        deleted_by
    );


-- sqlcl_snapshot {"hash":"a37bf03938289327df114ec006246663b3916a60","type":"INDEX","name":"IDX_GOM_AGREEMENT_X_ORG_DELETE_LOG_DELETED_BY","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_AGREEMENT_X_ORG_DELETE_LOG_DELETED_BY</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_AGREEMENT_X_ORG_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_BY</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}