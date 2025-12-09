create index halodb.idx_gom_dev_mfr_inv_delete_log_deleted_rowid on
    halodb.gom_dev_mfr_inv_delete_log (
        deleted_rowid
    );


-- sqlcl_snapshot {"hash":"d2bb7a15138b23691233b2301243dae8e98bbd33","type":"INDEX","name":"IDX_GOM_DEV_MFR_INV_DELETE_LOG_DELETED_ROWID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_DEV_MFR_INV_DELETE_LOG_DELETED_ROWID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_DEV_MFR_INV_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_ROWID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}