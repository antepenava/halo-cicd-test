create index halodb.idx_gom_process_master_x_territory_last_modified_date on
    halodb.gom_process_master_x_territory (
        last_modified_date
    );


-- sqlcl_snapshot {"hash":"5ea91fa939605f3c9ed94be42c6716ed68482ac5","type":"INDEX","name":"IDX_GOM_PROCESS_MASTER_X_TERRITORY_LAST_MODIFIED_DATE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_PROCESS_MASTER_X_TERRITORY_LAST_MODIFIED_DATE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_MASTER_X_TERRITORY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}