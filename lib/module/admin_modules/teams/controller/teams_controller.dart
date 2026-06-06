import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';
import 'package:daily_apps/model/response/teams.dart';

class TeamsController extends State<TeamsView> {
  static late TeamsController instance;
  late TeamsView view;

  @override
  void initState() {
    super.initState();
    getAllTeams();
    instance = this;
    WidgetsBinding.instance.addPostFrameCallback((_) => onReady());
  }

  void onReady() {}

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.build(context, this);
  
  List<Teams> teams = [];
  getAllTeams() async {
    teams = await TeamsService().getAll();
    setState(() {});
  }

  deleteTeams(int teamId) async {
    await TeamsService().delete(teamId);
    getAllTeams();
  }
}
