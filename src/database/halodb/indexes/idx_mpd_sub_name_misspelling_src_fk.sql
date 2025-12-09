create index halodb.idx_mpd_sub_name_misspelling_src_fk on
    halodb.mpd_substance_name_misspelling (
        mpd_st_source_id
    );


-- sqlcl_snapshot {"hash":"e0645183eeb4ec43d84987bcc618cddad06dcdca","type":"INDEX","name":"IDX_MPD_SUB_NAME_MISSPELLING_SRC_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SUB_NAME_MISSPELLING_SRC_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SUBSTANCE_NAME_MISSPELLING</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_ST_SOURCE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}