create index halodb.idx_gssrl_master_id_revision on
    halodb.gom_schedule_submission_records_log (
        master_id,
        revision
    );


-- sqlcl_snapshot {"hash":"7ec051802851c14da44efbea955e49f93c9a4ea7","type":"INDEX","name":"IDX_GSSRL_MASTER_ID_REVISION","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GSSRL_MASTER_ID_REVISION</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_SCHEDULE_SUBMISSION_RECORDS_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>REVISION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}