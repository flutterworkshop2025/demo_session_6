import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/app_colors.dart';

import '../../data/model/quote.dart';
import '../../view_model/quote_bloc/quote_cubit.dart';
import '../../view_model/quote_bloc/quote_state.dart';

class QouteScreen extends StatefulWidget {
  const QouteScreen({super.key});

  @override
  State<QouteScreen> createState() => _QouteScreenState();
}

class _QouteScreenState extends State<QouteScreen> {
  @override
  void initState() {
    super.initState();
    context.read<QuoteCubit>().loadQuotes();
  }

  //final List<Qoute> qoutes = DummyData.qoutes;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<QuoteCubit, QuoteState>(
          builder:
              (context, state) =>
                  (state is LoadingState)
                      ? CircularProgressIndicator()
                      : (state is SuccessState)
                      ? ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: state.quotes.length,
                        itemBuilder: (context, index) {
                          final Quote qoute = state.quotes[index];
                          return Card(
                            color: Colors.white,
                            elevation: 3,
                            margin: const EdgeInsets.symmetric(vertical: 8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '"${qoute.content}"',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontStyle: FontStyle.italic,
                                      color: Colors.black87,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    "- ${qoute.author ?? "Unknown"}",
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.mainColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      )
                      : (state is FailureState)
                      ? Center(child: Text(state.errorMsg))
                      : Center(child: Text("No quotes yet")),
        ),
      ),
    );
  }
}
