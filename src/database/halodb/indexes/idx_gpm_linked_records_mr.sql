create index halodb.idx_gpm_linked_records_mr on
    halodb.gom_process_master_linked_records (
        master_id,
        revision
    );


-- sqlcl_snapshot {"hash":"c12f2326af839e866f0c579a42f482604c3d892b","type":"INDEX","name":"IDX_GPM_LINKED_RECORDS_MR","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GPM_LINKED_RECORDS_MR</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_MASTER_LINKED_RECORDS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>REVISION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}