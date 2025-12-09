create index halodb.idx_mpd_substance_subid_entity_id on
    halodb.mpd_substance_subid (
        entity_id
    );


-- sqlcl_snapshot {"hash":"3e5b5ca799f8a9f2f1cca373ec5d708acd03ffa7","type":"INDEX","name":"IDX_MPD_SUBSTANCE_SUBID_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SUBSTANCE_SUBID_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SUBSTANCE_SUBID</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}