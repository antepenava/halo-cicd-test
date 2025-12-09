create unique index halodb.idx_whodd_crt_jp_id_type_cd_id_pk on
    halodb.whodd_crt_jp_id_type_cd (
        whodd_crt_jp_id_type_cd_id
    );


-- sqlcl_snapshot {"hash":"920d87fb6ba296619b11c972c6047d2b15d686a2","type":"INDEX","name":"IDX_WHODD_CRT_JP_ID_TYPE_CD_ID_PK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_CRT_JP_ID_TYPE_CD_ID_PK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_CRT_JP_ID_TYPE_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_CRT_JP_ID_TYPE_CD_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}