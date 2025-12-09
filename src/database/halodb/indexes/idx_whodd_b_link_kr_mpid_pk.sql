create unique index halodb.idx_whodd_b_link_kr_mpid_pk on
    halodb.whodd_b_link_korea_mpid (
        whodd_b_link_korea_mpid_id
    );


-- sqlcl_snapshot {"hash":"bb1d6f3d2a841fcd08b1675fe6269e256343e4f6","type":"INDEX","name":"IDX_WHODD_B_LINK_KR_MPID_PK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_B_LINK_KR_MPID_PK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_B_LINK_KOREA_MPID</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_B_LINK_KOREA_MPID_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}