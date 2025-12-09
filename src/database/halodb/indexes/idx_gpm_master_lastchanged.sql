create index halodb.idx_gpm_master_lastchanged on
    halodb.gom_process_master (
        master_lastchanged
    );


-- sqlcl_snapshot {"hash":"ba4d4cba5fc571094ccff3ed854ef0b9f5110cd2","type":"INDEX","name":"IDX_GPM_MASTER_LASTCHANGED","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GPM_MASTER_LASTCHANGED</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_MASTER</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_LASTCHANGED</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}