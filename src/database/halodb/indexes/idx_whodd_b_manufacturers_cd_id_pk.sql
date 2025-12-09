create unique index halodb.idx_whodd_b_manufacturers_cd_id_pk on
    halodb.whodd_b_manufacturers_cd (
        whodd_b_manufacturers_cd_id
    );


-- sqlcl_snapshot {"hash":"e449b28a2836a4021796978f3f7d371243dc8ad9","type":"INDEX","name":"IDX_WHODD_B_MANUFACTURERS_CD_ID_PK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_B_MANUFACTURERS_CD_ID_PK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_B_MANUFACTURERS_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_B_MANUFACTURERS_CD_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}