create index halodb.idx_gpm_title_u on
    halodb.gom_process_master ( substr(
        upper(master_title),
        1,
        1500
    ) );


-- sqlcl_snapshot {"hash":"c8a2113da09241db09f102d54b961eaf599204e3","type":"INDEX","name":"IDX_GPM_TITLE_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GPM_TITLE_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_MASTER</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SUBSTR(UPPER(\"MASTER_TITLE\"),1,1500)</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}