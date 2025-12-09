create index halodb.idx_gpm_coreprocess on
    halodb.gom_process_master (
        master_coreprocess
    );


-- sqlcl_snapshot {"hash":"5dc7fd0305b5cc74ba710f23dce62d950545861d","type":"INDEX","name":"IDX_GPM_COREPROCESS","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GPM_COREPROCESS</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_MASTER</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_COREPROCESS</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}