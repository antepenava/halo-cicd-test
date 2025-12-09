create index halodb.idx_whodd_b_manufacturers_cd_type_e on
    halodb.whodd_b_manufacturers_cd (
        cd_type,
        entity_id
    );


-- sqlcl_snapshot {"hash":"6176613360a1a2da4cfd3c346c7dbba263705fe4","type":"INDEX","name":"IDX_WHODD_B_MANUFACTURERS_CD_TYPE_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_B_MANUFACTURERS_CD_TYPE_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_B_MANUFACTURERS_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>CD_TYPE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}