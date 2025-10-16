import 'package:flutter/material.dart';

import '../Services/news_services.dart';

class NewsScreen   extends StatefulWidget {
  const NewsScreen({Key? key}) : super(key: key);

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  List<dynamic> newslist=[];
  bool isloading = true;

  void initState() {
    super.initState();
    fetchNews();
  }
  void fetchNews() async {
    final fetchedArticles = await NewsServices().fetchNews();
    setState(() {
      newslist= fetchedArticles;
      isloading = false;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Football News'),
      ),
      body: isloading?const Center(child: CircularProgressIndicator(),
      ):ListView.builder(itemCount: newslist.length,
          itemBuilder:(context,index){
        final item=newslist[index];
        // return Container(
        //   child:
        //     Column(children: [
        //       if(item("photo_url")!=null)
        //         Image.network(item["photo_url"],height: 200,width: 500,),
        //       Text(  item['title']??"no title",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15),),
        //       Text(item["author"]??"no author",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15)),
        //       TextButton(
        //         onPressed: () {},
        //         child: const Text("Read More"),
        //       ),
        //     ],)
        // );
        return ListTile(
            title: Text(item["title"]?? 'No Title'),
            subtitle: Text(item['description'] ?? ''));
          }
          )
    );
  }
}
