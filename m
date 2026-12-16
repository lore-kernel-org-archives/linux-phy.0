Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1ECC606A31D
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 00:39:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FjP7hMuD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbWmchzM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kWP//2oLGNalzI0loEtDSY4Bk3VzTydE0AwwLOVKOgY=; b=FjP7hMuD3AiDMX0jUH2lT2OVqP
	A9hiw/JxEAUD2hegSTV4n9JpwielUvOpTd0hn0OV9uWFQXg4C7HFWVY4bM9UFGnvh6Io7pl5N8XmN
	foNVAaqvb/Dv76E9BBR11F2ild/KdMKJPik/C8x7QdFtyjZKHvqJHxv7bwdTVNowH0Qae5UV5gtKd
	9FY7PBIfqpD2CU0Fz/WP44Jao+/tGobckrAiU7nhJuUvxdYhn9oCF7ix65Gu3gE8Q8QBQD3t7e5V2
	M+gs6RyWNs1axF9LosbAFTvicpMN2R+m9FLbBazDOqICQeYC08XpRLA7hEZ97oqVIlQ2seuwWvoFW
	H+drzrhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdd3f-0000000BxZb-26Op;
	Wed, 16 Dec 2026 00:39:51 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdd3d-0000000BxZQ-3U1U
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 00:39:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EDF8C62619;
	Wed, 16 Dec 2026 00:39:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 519A21F00936;
	Wed, 16 Dec 2026 00:39:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797381588;
	bh=lvb260tiuPuMCf1jcttIEf1eFvSdJisYVxzFnvFDagg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LbWmchzMmZzctcJHGsljzx3JozDCE4vyqePAn31HX99XcMXOTTBijZlhV8BZ+gW4M
	 lEg7YvUfmtb48iH88WKM2inf6DqLJkQ4myz0M6gsFF7R14rZReqkcm5xL+KVv1YEvZ
	 hXZNkZmBwKBJG7+q2SiwbAgI06gfGCe2ziJocvtqGzYaDrotZP/6EJemuIFz+I3/48
	 ywgeYjjdD31H+z/QEJ/HijPYvWONyHJGTCS9dt7buz8aRsjUbKhMpie+Jja4vl+D1B
	 3m2XQVqrkFeJtE6zFQCwQW7wNnFAOEIq26BuKTbQBWiIGkvZ4+uax73sYaYkQwgA4E
	 UxWaz1n9LP+RQ==
Message-ID: <sashiko-outbox-271721@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 04/18] dt-bindings: phy: qcom,ipq806x-usb-phy-ss: add
 the MSM8974 reset and supply
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261216-msm8974-usb3-v3-4-22f424155c58@oss.qualcomm.com>
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
 <20261216-msm8974-usb3-v3-4-22f424155c58@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 00:39:47 +0000
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHQtYmluZGluZ3M6IHBoeTog
cWNvbSxpcHE4MDZ4LXVzYi1waHktc3M6IGZvcmJpZHMgcmVzZXRzIG9uCiAgSVBRODA2eAotLQoK
Y29tbWl0IDliODEzNDFiY2ZkZDU1ODUyOThkZmRjZjdiMTYxZjZkZDQzOGFiYjUKQXV0aG9yOiBE
bWl0cnkgQmFyeXNoa292IDxkbWl0cnkuYmFyeXNoa292QG9zcy5xdWFsY29tbS5jb20+CgpkdC1i
aW5kaW5nczogcGh5OiBxY29tLGlwcTgwNngtdXNiLXBoeS1zczogYWRkIHRoZSBNU004OTc0IHJl
c2V0IGFuZCBzdXBwbHkKClRoaXMgY29tbWl0IGFkZHMgdGhlIHJlc2V0cyBhbmQgdmRkYTFwOC1z
dXBwbHkgcHJvcGVydGllcyB0byB0aGUKcWNvbSxpcHE4MDZ4LXVzYi1waHktc3MgYmluZGluZywg
bWFraW5nIHRoZW0gcmVxdWlyZWQgZm9yCnFjb20sbXNtODk3NC11c2ItcGh5LXNzIGFuZCBkaXNh
bGxvd2VkIGZvciBxY29tLGlwcTgwNngtdXNiLXBoeS1zcy4KCj4gZGlmZiAtLWdpdCBhL0RvY3Vt
ZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9waHkvcWNvbSxpcHE4MDZ4LXVzYi1waHktc3Mu
eWFtbCBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9waHkvcWNvbSxpcHE4MDZ4
LXVzYi1waHktc3MueWFtbAo+IGluZGV4IDY3Zjg2NTIxYzU4MDYuLmQ1MzVmMzYwMTBhYjUgMTAw
NjQ0Cj4gLS0tIGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3BoeS9xY29tLGlw
cTgwNngtdXNiLXBoeS1zcy55YW1sCj4gKysrIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2Jp
bmRpbmdzL3BoeS9xY29tLGlwcTgwNngtdXNiLXBoeS1zcy55YW1sCgpbIC4uLiBdCgo+IEBAIC02
MSw2ICs2NywyMCBAQCByZXF1aXJlZDoKPiAgICAtIGNsb2Nrcwo+ICAgIC0gY2xvY2stbmFtZXMK
PiAgCj4gK2FsbE9mOgo+ICsgIC0gaWY6Cj4gKyAgICAgIHByb3BlcnRpZXM6Cj4gKyAgICAgICAg
Y29tcGF0aWJsZToKPiArICAgICAgICAgIGNvbnN0OiBxY29tLG1zbTg5NzQtdXNiLXBoeS1zcwo+
ICsgICAgdGhlbjoKPiArICAgICAgcmVxdWlyZWQ6Cj4gKyAgICAgICAgLSByZXNldHMKPiArICAg
ICAgICAtIHZkZGExcDgtc3VwcGx5Cj4gKyAgICBlbHNlOgo+ICsgICAgICBwcm9wZXJ0aWVzOgo+
ICsgICAgICAgIHJlc2V0czogZmFsc2UKPiArICAgICAgICB2ZGRhMXA4LXN1cHBseTogZmFsc2UK
CltTZXZlcml0eTogTG93XQpTaG91bGQgcmVzZXRzIHJlYWxseSBiZSBkaXNhbGxvd2VkIGZvciBx
Y29tLGlwcTgwNngtdXNiLXBoeS1zcz8KClRoZSBJUFE4MDZ4IEdDQyBleHBvc2VzIGRlZGljYXRl
ZCBVU0IzMCBQSFkgcmVzZXQgbGluZXMgKFVTQjMwXzBfUEhZX1JFU0VUCmFuZCBVU0IzMF8xX1BI
WV9SRVNFVCBpbiBkcml2ZXJzL2Nsay9xY29tL2djYy1pcHE4MDZ4LmMgYW5kCmluY2x1ZGUvZHQt
YmluZGluZ3MvcmVzZXQvcWNvbSxnY2MtaXBxODA2eC5oKS4gIEZvcmJpZGRpbmcgcmVzZXRzIGhl
cmUKcmVqZWN0cyBhbnkgSVBRODA2eCBEVCBub2RlIHRoYXQgZGVzY3JpYmVzIGl0cyBQSFkgcmVz
ZXQgbGluZS4KCkRyb3BwaW5nIHJlc2V0czogZmFsc2UgZnJvbSB0aGUgZWxzZSBicmFuY2ggbGVh
dmVzIHJlc2V0cyBvcHRpb25hbCBmb3IKcWNvbSxpcHE4MDZ4LXVzYi1waHktc3MsIHByZXNlcnZp
bmcgYmFja3dhcmRzIGNvbXBhdGliaWxpdHkgd2l0aCBleGlzdGluZwpEVEJzIHdoaWxlIGFsbG93
aW5nIElQUTgwNnggRFRTIGZpbGVzIHRvIGRlc2NyaWJlIHRoZSByZXNldC4KCi0tIApTYXNoaWtv
IEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTYtbXNt
ODk3NC11c2IzLXYzLTAtMjJmNDI0MTU1YzU4QG9zcy5xdWFsY29tbS5jb20/cGFydD00CgotLSAK
bGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRw
czovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
