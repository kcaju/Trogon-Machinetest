// To parse this JSON data, do
//
//     final homeResponseModel = homeResponseModelFromJson(jsonString);

import 'dart:convert';

HomeResponseModel homeResponseModelFromJson(String str) =>
    HomeResponseModel.fromJson(json.decode(str));

String homeResponseModelToJson(HomeResponseModel data) =>
    json.encode(data.toJson());

class HomeResponseModel {
  User? user;
  List<HeroBanner>? heroBanners;
  ActiveCourse? activeCourse;
  List<PopularCourse>? popularCourses;
  LiveSession? liveSession;
  Community? community;
  List<Testimonial>? testimonials;
  Support? support;

  HomeResponseModel({
    this.user,
    this.heroBanners,
    this.activeCourse,
    this.popularCourses,
    this.liveSession,
    this.community,
    this.testimonials,
    this.support,
  });

  factory HomeResponseModel.fromJson(Map<String, dynamic> json) =>
      HomeResponseModel(
        user: json["user"] == null ? null : User.fromJson(json["user"]),
        heroBanners: json["hero_banners"] == null
            ? []
            : List<HeroBanner>.from(
                json["hero_banners"]!.map((x) => HeroBanner.fromJson(x))),
        activeCourse: json["active_course"] == null
            ? null
            : ActiveCourse.fromJson(json["active_course"]),
        popularCourses: json["popular_courses"] == null
            ? []
            : List<PopularCourse>.from(
                json["popular_courses"]!.map((x) => PopularCourse.fromJson(x))),
        liveSession: json["live_session"] == null
            ? null
            : LiveSession.fromJson(json["live_session"]),
        community: json["community"] == null
            ? null
            : Community.fromJson(json["community"]),
        testimonials: json["testimonials"] == null
            ? []
            : List<Testimonial>.from(
                json["testimonials"]!.map((x) => Testimonial.fromJson(x))),
        support:
            json["support"] == null ? null : Support.fromJson(json["support"]),
      );

  Map<String, dynamic> toJson() => {
        "user": user?.toJson(),
        "hero_banners": heroBanners == null
            ? []
            : List<dynamic>.from(heroBanners!.map((x) => x.toJson())),
        "active_course": activeCourse?.toJson(),
        "popular_courses": popularCourses == null
            ? []
            : List<dynamic>.from(popularCourses!.map((x) => x.toJson())),
        "live_session": liveSession?.toJson(),
        "community": community?.toJson(),
        "testimonials": testimonials == null
            ? []
            : List<dynamic>.from(testimonials!.map((x) => x.toJson())),
        "support": support?.toJson(),
      };
}

class ActiveCourse {
  int? id;
  String? title;
  int? progress;
  int? testsCompleted;
  int? totalTests;

  ActiveCourse({
    this.id,
    this.title,
    this.progress,
    this.testsCompleted,
    this.totalTests,
  });

  factory ActiveCourse.fromJson(Map<String, dynamic> json) => ActiveCourse(
        id: json["id"],
        title: json["title"],
        progress: json["progress"],
        testsCompleted: json["tests_completed"],
        totalTests: json["total_tests"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "progress": progress,
        "tests_completed": testsCompleted,
        "total_tests": totalTests,
      };
}

class Community {
  int? id;
  String? name;
  int? activeMembers;
  String? description;
  RecentActivity? recentActivity;
  String? action;

  Community({
    this.id,
    this.name,
    this.activeMembers,
    this.description,
    this.recentActivity,
    this.action,
  });

  factory Community.fromJson(Map<String, dynamic> json) => Community(
        id: json["id"],
        name: json["name"],
        activeMembers: json["active_members"],
        description: json["description"],
        recentActivity: json["recent_activity"] == null
            ? null
            : RecentActivity.fromJson(json["recent_activity"]),
        action: json["action"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "active_members": activeMembers,
        "description": description,
        "recent_activity": recentActivity?.toJson(),
        "action": action,
      };
}

class RecentActivity {
  int? recentPosts;
  String? status;
  List<RecentMember>? recentMembers;

  RecentActivity({
    this.recentPosts,
    this.status,
    this.recentMembers,
  });

  factory RecentActivity.fromJson(Map<String, dynamic> json) => RecentActivity(
        recentPosts: json["recent_posts"],
        status: json["status"],
        recentMembers: json["recent_members"] == null
            ? []
            : List<RecentMember>.from(
                json["recent_members"]!.map((x) => RecentMember.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "recent_posts": recentPosts,
        "status": status,
        "recent_members": recentMembers == null
            ? []
            : List<dynamic>.from(recentMembers!.map((x) => x.toJson())),
      };
}

class RecentMember {
  int? id;
  String? avatar;

  RecentMember({
    this.id,
    this.avatar,
  });

  factory RecentMember.fromJson(Map<String, dynamic> json) => RecentMember(
        id: json["id"],
        avatar: json["avatar"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "avatar": avatar,
      };
}

class HeroBanner {
  int? id;
  String? title;
  String? image;
  bool? isActive;
  String? action;

  HeroBanner({
    this.id,
    this.title,
    this.image,
    this.isActive,
    this.action,
  });

  factory HeroBanner.fromJson(Map<String, dynamic> json) => HeroBanner(
        id: json["id"],
        title: json["title"],
        image: json["image"],
        isActive: json["is_active"],
        action: json["action"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "image": image,
        "is_active": isActive,
        "action": action,
      };
}

class LiveSession {
  int? id;
  bool? isLive;
  String? title;
  Instructor? instructor;
  SessionDetails? sessionDetails;
  String? action;

  LiveSession({
    this.id,
    this.isLive,
    this.title,
    this.instructor,
    this.sessionDetails,
    this.action,
  });

  factory LiveSession.fromJson(Map<String, dynamic> json) => LiveSession(
        id: json["id"],
        isLive: json["is_live"],
        title: json["title"],
        instructor: json["instructor"] == null
            ? null
            : Instructor.fromJson(json["instructor"]),
        sessionDetails: json["session_details"] == null
            ? null
            : SessionDetails.fromJson(json["session_details"]),
        action: json["action"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "is_live": isLive,
        "title": title,
        "instructor": instructor?.toJson(),
        "session_details": sessionDetails?.toJson(),
        "action": action,
      };
}

class Instructor {
  String? name;

  Instructor({
    this.name,
  });

  factory Instructor.fromJson(Map<String, dynamic> json) => Instructor(
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
      };
}

class SessionDetails {
  int? sessionNumber;
  String? date;
  String? time;

  SessionDetails({
    this.sessionNumber,
    this.date,
    this.time,
  });

  factory SessionDetails.fromJson(Map<String, dynamic> json) => SessionDetails(
        sessionNumber: json["session_number"],
        date: json["date"],
        time: json["time"],
      );

  Map<String, dynamic> toJson() => {
        "session_number": sessionNumber,
        "date": date,
        "time": time,
      };
}

class PopularCourse {
  int? id;
  String? name;
  List<HeroBanner>? courses;

  PopularCourse({
    this.id,
    this.name,
    this.courses,
  });

  factory PopularCourse.fromJson(Map<String, dynamic> json) => PopularCourse(
        id: json["id"],
        name: json["name"],
        courses: json["courses"] == null
            ? []
            : List<HeroBanner>.from(
                json["courses"]!.map((x) => HeroBanner.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "courses": courses == null
            ? []
            : List<dynamic>.from(courses!.map((x) => x.toJson())),
      };
}

class Support {
  String? title;
  String? description;
  String? exampleQuestion;
  String? illustration;
  List<Action>? actions;

  Support({
    this.title,
    this.description,
    this.exampleQuestion,
    this.illustration,
    this.actions,
  });

  factory Support.fromJson(Map<String, dynamic> json) => Support(
        title: json["title"],
        description: json["description"],
        exampleQuestion: json["example_question"],
        illustration: json["illustration"],
        actions: json["actions"] == null
            ? []
            : List<Action>.from(
                json["actions"]!.map((x) => Action.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "title": title,
        "description": description,
        "example_question": exampleQuestion,
        "illustration": illustration,
        "actions": actions == null
            ? []
            : List<dynamic>.from(actions!.map((x) => x.toJson())),
      };
}

class Action {
  String? type;
  String? label;
  String? icon;

  Action({
    this.type,
    this.label,
    this.icon,
  });

  factory Action.fromJson(Map<String, dynamic> json) => Action(
        type: json["type"],
        label: json["label"],
        icon: json["icon"],
      );

  Map<String, dynamic> toJson() => {
        "type": type,
        "label": label,
        "icon": icon,
      };
}

class Testimonial {
  int? id;
  Learner? learner;
  String? review;
  bool? isActive;

  Testimonial({
    this.id,
    this.learner,
    this.review,
    this.isActive,
  });

  factory Testimonial.fromJson(Map<String, dynamic> json) => Testimonial(
        id: json["id"],
        learner:
            json["learner"] == null ? null : Learner.fromJson(json["learner"]),
        review: json["review"],
        isActive: json["is_active"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "learner": learner?.toJson(),
        "review": review,
        "is_active": isActive,
      };
}

class Learner {
  String? name;
  String? avatar;

  Learner({
    this.name,
    this.avatar,
  });

  factory Learner.fromJson(Map<String, dynamic> json) => Learner(
        name: json["name"],
        avatar: json["avatar"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "avatar": avatar,
      };
}

class User {
  String? name;
  String? greeting;
  Streak? streak;

  User({
    this.name,
    this.greeting,
    this.streak,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
        name: json["name"],
        greeting: json["greeting"],
        streak: json["streak"] == null ? null : Streak.fromJson(json["streak"]),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "greeting": greeting,
        "streak": streak?.toJson(),
      };
}

class Streak {
  int? days;
  String? icon;

  Streak({
    this.days,
    this.icon,
  });

  factory Streak.fromJson(Map<String, dynamic> json) => Streak(
        days: json["days"],
        icon: json["icon"],
      );

  Map<String, dynamic> toJson() => {
        "days": days,
        "icon": icon,
      };
}
