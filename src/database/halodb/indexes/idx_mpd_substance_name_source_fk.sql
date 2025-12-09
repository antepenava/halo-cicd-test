create index halodb.idx_mpd_substance_name_source_fk on
    halodb.mpd_substance_name (
        mpd_st_source_id
    );


-- sqlcl_snapshot {"hash":"92d0bd56924a2bbc2b1bc0b09e37920ba2682e5b","type":"INDEX","name":"IDX_MPD_SUBSTANCE_NAME_SOURCE_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SUBSTANCE_NAME_SOURCE_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SUBSTANCE_NAME</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_ST_SOURCE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}