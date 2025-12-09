create index halodb.idx_mir_pmcfpmpf_id_entity_id on
    halodb.mir_pmcfpmpf_id (
        entity_id
    );


-- sqlcl_snapshot {"hash":"18bc38caf5c3f07e0fde27e30ada493314574dfb","type":"INDEX","name":"IDX_MIR_PMCFPMPF_ID_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_PMCFPMPF_ID_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_PMCFPMPF_ID</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}