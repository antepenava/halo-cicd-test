create unique index halodb.idx_whodd_b_link_kr_cas_pk on
    halodb.whodd_b_link_korea_cas (
        whodd_b_link_korea_cas_id
    );


-- sqlcl_snapshot {"hash":"a705a3403c82c43a1dc8fc3f7f344b53c446a4fb","type":"INDEX","name":"IDX_WHODD_B_LINK_KR_CAS_PK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_B_LINK_KR_CAS_PK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_B_LINK_KOREA_CAS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_B_LINK_KOREA_CAS_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}