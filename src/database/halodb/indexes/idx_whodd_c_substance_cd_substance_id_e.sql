create index halodb.idx_whodd_c_substance_cd_substance_id_e on
    halodb.whodd_c_substance_cd (
        substance_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"44db8f8a882421ac4e120e057e930148cc63a19c","type":"INDEX","name":"IDX_WHODD_C_SUBSTANCE_CD_SUBSTANCE_ID_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_SUBSTANCE_CD_SUBSTANCE_ID_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_SUBSTANCE_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SUBSTANCE_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}