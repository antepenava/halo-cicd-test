create index halodb.idx_gom_orgentities_src_slc on
    halodb.gom_orgentities (
        mpd_st_source_id,
        sender_local_code
    );


-- sqlcl_snapshot {"hash":"ed12730fc9a8f877c825ef08ec3fbf7ffaf92f77","type":"INDEX","name":"IDX_GOM_ORGENTITIES_SRC_SLC","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_ORGENTITIES_SRC_SLC</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_ORGENTITIES</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_ST_SOURCE_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>SENDER_LOCAL_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}