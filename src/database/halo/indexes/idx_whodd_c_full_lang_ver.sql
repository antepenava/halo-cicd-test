create index halo.idx_whodd_c_full_lang_ver on
    halodb.whodd_c_full (
        language_code,
        whodd_c_version_id
    );


-- sqlcl_snapshot {"hash":"2efc018b170eab548950525ff11b24306d14bc95","type":"INDEX","name":"IDX_WHODD_C_FULL_LANG_VER","schemaName":"HALO","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALO</SCHEMA>\n   <NAME>IDX_WHODD_C_FULL_LANG_VER</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_FULL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LANGUAGE_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}