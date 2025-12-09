create index halodb.idx_mpd_substance_group_substance_entity_id on
    halodb.mpd_substance_group_substance (
        entity_id
    );


-- sqlcl_snapshot {"hash":"823f2864b36b5b87bcdd1e4819eb16669facf462","type":"INDEX","name":"IDX_MPD_SUBSTANCE_GROUP_SUBSTANCE_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SUBSTANCE_GROUP_SUBSTANCE_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SUBSTANCE_GROUP_SUBSTANCE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}