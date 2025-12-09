create index halodb.gom_process_master_x_terr_tid on
    halodb.gom_process_master_x_territory (
        gxt_territory_id
    );


-- sqlcl_snapshot {"hash":"906bb615b2b710fe7923989a96faa35e3c5de5d1","type":"INDEX","name":"GOM_PROCESS_MASTER_X_TERR_TID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>GOM_PROCESS_MASTER_X_TERR_TID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_MASTER_X_TERRITORY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>GXT_TERRITORY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}