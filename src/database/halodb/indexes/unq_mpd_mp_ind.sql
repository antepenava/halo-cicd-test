create unique index halodb.unq_mpd_mp_ind on
    halodb.mpd_mp_ind (
        mpd_mp_id,
        meddra_version,
        meddra_level,
        meddra_code,
        entity_id
    );


-- sqlcl_snapshot {"hash":"00d037556810fae682b8bf2f10d3979b62525cd9","type":"INDEX","name":"UNQ_MPD_MP_IND","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>UNQ_MPD_MP_IND</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_IND</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_MP_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>MEDDRA_VERSION</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>MEDDRA_LEVEL</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>MEDDRA_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}