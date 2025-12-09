create index halodb.idx_mpd_substance_suppress_coding_flag on
    halodb.mpd_substance (
        suppress_coding_flag
    );


-- sqlcl_snapshot {"hash":"dc72ba2acdf03264311d15432e6ed2b3e7b1a35a","type":"INDEX","name":"IDX_MPD_SUBSTANCE_SUPPRESS_CODING_FLAG","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SUBSTANCE_SUPPRESS_CODING_FLAG</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SUBSTANCE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SUPPRESS_CODING_FLAG</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}