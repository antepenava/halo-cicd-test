create index halodb.idx_gpm_master_createtime on
    halodb.gom_process_master (
        master_createtime
    );


-- sqlcl_snapshot {"hash":"40898956c3cfc859256a7f504c32218e6ef342e8","type":"INDEX","name":"IDX_GPM_MASTER_CREATETIME","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GPM_MASTER_CREATETIME</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_MASTER</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_CREATETIME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}