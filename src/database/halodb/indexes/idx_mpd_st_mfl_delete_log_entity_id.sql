create index halodb.idx_mpd_st_mfl_delete_log_entity_id on
    halodb.mpd_st_mfl_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"b3eec79396738d2916aa29b158498c362efee28b","type":"INDEX","name":"IDX_MPD_ST_MFL_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_ST_MFL_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_ST_MFL_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}