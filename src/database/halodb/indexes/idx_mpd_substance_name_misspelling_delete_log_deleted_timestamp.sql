create index halodb.idx_mpd_substance_name_misspelling_delete_log_deleted_timestamp on
    halodb.mpd_substance_name_misspelling_delete_log (
        deleted_timestamp
    );


-- sqlcl_snapshot {"hash":"2806e9791c7e1dc4d3d3a240d6c3ef6a7d5e0c37","type":"INDEX","name":"IDX_MPD_SUBSTANCE_NAME_MISSPELLING_DELETE_LOG_DELETED_TIMESTAMP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SUBSTANCE_NAME_MISSPELLING_DELETE_LOG_DELETED_TIMESTAMP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SUBSTANCE_NAME_MISSPELLING_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}