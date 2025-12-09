create index halodb.idx_whodd_c_reference_cd_reference_code_e on
    halodb.whodd_c_reference_cd (
        reference_code,
        entity_id
    );


-- sqlcl_snapshot {"hash":"0058e28cffa3e76f78744ed8a8f07a410c471aa2","type":"INDEX","name":"IDX_WHODD_C_REFERENCE_CD_REFERENCE_CODE_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_REFERENCE_CD_REFERENCE_CODE_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_REFERENCE_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>REFERENCE_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}