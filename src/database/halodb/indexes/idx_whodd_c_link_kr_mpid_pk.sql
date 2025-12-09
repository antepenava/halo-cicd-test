create unique index halodb.idx_whodd_c_link_kr_mpid_pk on
    halodb.whodd_c_link_korea_mpid (
        whodd_c_link_korea_mpid_id
    );


-- sqlcl_snapshot {"hash":"e272ffa53fc55b4195e216574ad84eb1889fc7e5","type":"INDEX","name":"IDX_WHODD_C_LINK_KR_MPID_PK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_LINK_KR_MPID_PK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_LINK_KOREA_MPID</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_LINK_KOREA_MPID_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}