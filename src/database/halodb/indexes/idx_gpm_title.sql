create index halodb.idx_gpm_title on
    halodb.gom_process_master ( substr(master_title, 1, 1500) );


-- sqlcl_snapshot {"hash":"850855e26d4a17cc4412187ad1f2291f8a460da2","type":"INDEX","name":"IDX_GPM_TITLE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GPM_TITLE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_MASTER</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SUBSTR(\"MASTER_TITLE\",1,1500)</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}