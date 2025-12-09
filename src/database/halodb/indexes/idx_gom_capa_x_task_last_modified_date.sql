create index halodb.idx_gom_capa_x_task_last_modified_date on
    halodb.gom_capa_x_task (
        last_modified_date
    );


-- sqlcl_snapshot {"hash":"6218e32553b0dae9ed817bc7aa36979d5bdcd38a","type":"INDEX","name":"IDX_GOM_CAPA_X_TASK_LAST_MODIFIED_DATE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_CAPA_X_TASK_LAST_MODIFIED_DATE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_CAPA_X_TASK</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}