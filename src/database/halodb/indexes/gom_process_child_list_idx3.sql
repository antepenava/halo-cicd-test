create index halodb.gom_process_child_list_idx3 on
    halodb.gom_process_child_list (
        page_id
    );


-- sqlcl_snapshot {"hash":"a7151a4727b26953b73fc17d5e31e071d412a66a","type":"INDEX","name":"GOM_PROCESS_CHILD_LIST_IDX3","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>GOM_PROCESS_CHILD_LIST_IDX3</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_CHILD_LIST</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PAGE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}