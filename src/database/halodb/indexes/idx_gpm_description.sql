create index halodb.idx_gpm_description on
    halodb.gom_process_master ( substr(master_description, 1, 1500) );


-- sqlcl_snapshot {"hash":"5bd9853808bafac24ec929bb6019c5f7d0beeeb3","type":"INDEX","name":"IDX_GPM_DESCRIPTION","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GPM_DESCRIPTION</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_MASTER</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SUBSTR(\"MASTER_DESCRIPTION\",1,1500)</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}