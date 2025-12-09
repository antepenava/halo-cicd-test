create index halodb.idx_mir_mfr_investigation_entity_id on
    halodb.mir_mfr_investigation (
        entity_id
    );


-- sqlcl_snapshot {"hash":"cb17968bce29d69d18c196c32c0f53e8715b946a","type":"INDEX","name":"IDX_MIR_MFR_INVESTIGATION_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_MFR_INVESTIGATION_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_MFR_INVESTIGATION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}