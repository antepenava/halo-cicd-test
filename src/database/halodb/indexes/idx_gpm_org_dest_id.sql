create index halodb.idx_gpm_org_dest_id on
    halodb.gom_process_master (
        master_orgentity_dest_id
    );


-- sqlcl_snapshot {"hash":"500c7639d20295dc7db8d7a748c452fb046414b0","type":"INDEX","name":"IDX_GPM_ORG_DEST_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GPM_ORG_DEST_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_MASTER</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_ORGENTITY_DEST_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}