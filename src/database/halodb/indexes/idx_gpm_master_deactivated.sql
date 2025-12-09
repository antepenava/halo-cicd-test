create index halodb.idx_gpm_master_deactivated on
    halodb.gom_process_master (
        master_deactivated
    );


-- sqlcl_snapshot {"hash":"98cd6dcbb6b449b77bbbbaf25c451b7bfc8cbf2c","type":"INDEX","name":"IDX_GPM_MASTER_DEACTIVATED","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GPM_MASTER_DEACTIVATED</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_MASTER</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_DEACTIVATED</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}