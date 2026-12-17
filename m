Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9299606A31D
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 13:06:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=29F9WGO+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ibviUSLQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uU9W+/PHeX3pE2WvPAjSLx6xPiQSYr7Llk8dkxhhNA0=; b=29F9WGO+oKl5awXUXXUFZg4F7k
	PuO3goV/HGCrWmjR18dlPsV/GwKMIgDoDC2bl4cUeri3atLRKs197wXToqiHz3/6nuQfvHtvTknOo
	ggApnU+rR639UJ4HhgJI2yAOsBBI0/xSW/q7WKAyMGGEyNkm8zkeydNntIHxIQFZavVBKKwWMcrjx
	nJ+hTt9r55EoINP3oDJa0qe2GzSx4Nf4zeOsMQfmcti+O7rRxBUo/BAJ8F0YCPq8PSjMAMZwQWjR8
	gzBf3thEScd8OiiUsyB7w7kEO6Y2Eti7vitM01nNB/h2hGWWiR96dXL9YoJ2aOAMJmeqsHK99mbRf
	uj7TvdXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBBS-0000000Gq03-2PaR;
	Thu, 17 Dec 2026 13:06:10 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBBR-0000000Gpzc-22Sr
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 13:06:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4000144840;
	Thu, 17 Dec 2026 13:06:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E56BF1F00936;
	Thu, 17 Dec 2026 13:06:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512769;
	bh=LbF2Q6hB9pgr98vBdUqt++S5USOSgPU6sNB20S3iusg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ibviUSLQ1Zt8r8kPf6q5EX+7HStAiyaeylWY5X03nRaPlplKGonfMMCK8oce/D+uo
	 tnVCWQcBeICzEcdIBQ61DZ0KEJSf6qKEXsvmTP+XTnFvrQdS9OX4n67ldP6RwGt3Wd
	 3xlfXAvu98G4ZVHP+HpN8H0cLOHqGZYkHiV4AFO0I7mexwBib+9fQxQIKsaeEvy0iz
	 Kdjr0liR70MpFWWPCRDEXt+XbqJw4xyJ8dEEr9mM1SkvuALU9dEST3BZ4FH5kM3x1E
	 bdlKVkLY60WIoZVAJKuysDj2hkaImqGIYf1hZNTTti81PbVou41E6/wr1wh7EssDUn
	 MH9C5RMCQYHog==
Message-ID: <sashiko-outbox-275292@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 07/10] phy: qualcomm: qmp-combo: Extract common DP
 PHY init sequence
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261217-glymur-phy-v3-v9-7-d3562462dfc1@oss.qualcomm.com>
References: <20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com>
 <20261217-glymur-phy-v3-v9-7-d3562462dfc1@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 13:06:08 +0000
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0hpZ2hdIHBoeTogcWNvbTogcW1wLWNv
bWJvOiB3cm9uZyBjYWxsZXIgdXBkYXRlZCBpbgogIHFtcF92NF9jb25maWd1cmVfZHBfcGh5KCkK
LS0KCmNvbW1pdCA3NzRkY2U5Yzk5OGU3MGMyZTJhMjE4ZmFjMzczMmM1MTc2NGVjZTIwCkF1dGhv
cjogUml0ZXNoIEt1bWFyIDxyaXRlc2gua3VtYXJAb3NzLnF1YWxjb21tLmNvbT4KCnBoeTogcXVh
bGNvbW06IHFtcC1jb21ibzogRXh0cmFjdCBjb21tb24gRFAgUEhZIGluaXQgc2VxdWVuY2UKClRo
aXMgY29tbWl0IGV4dHJhY3RzIHRoZSBzaGFyZWQgRGlzcGxheVBvcnQgUEhZIGluaXRpYWxpemF0
aW9uIHNlcXVlbmNlIGludG8KcW1wX2NvbWJvX2NvbmZpZ3VyZV9kcF9waHlfY29tbW9uKCkgYW5k
IHVwZGF0ZXMgcW1wX3Y0NTZfY29uZmlndXJlX2RwX3BoeSgpCmFuZCBxbXBfdjRfY29uZmlndXJl
X2RwX3BoeSgpIHRvIGNhbGwgaXQuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9xdWFsY29t
bS9waHktcWNvbS1xbXAtY29tYm8uYyBiL2RyaXZlcnMvcGh5L3F1YWxjb21tL3BoeS1xY29tLXFt
cC1jb21iby5jCj4gaW5kZXggOTU0MjcyYTU5ODA4NC4uNTYwNGFiYTcxMTQ0NiAxMDA2NDQKPiAt
LS0gYS9kcml2ZXJzL3BoeS9xdWFsY29tbS9waHktcWNvbS1xbXAtY29tYm8uYwo+ICsrKyBiL2Ry
aXZlcnMvcGh5L3F1YWxjb21tL3BoeS1xY29tLXFtcC1jb21iby5jCgpbIC4uLiBdCgo+IEBAIC0z
OTk4LDcgKzQwMTYsNyBAQCBzdGF0aWMgaW50IHFtcF92NF9jb25maWd1cmVfZHBfcGh5KHN0cnVj
dCBxbXBfY29tYm8gKnFtcCkKPiAgCXUzMiBzdGF0dXM7Cj4gIAlpbnQgcmV0Owo+ICAKPiAtCXJl
dCA9IHFtcF92NDU2X2NvbmZpZ3VyZV9kcF9waHkocW1wKTsKPiArCXJldCA9IHFtcF9jb21ib19j
b25maWd1cmVfZHBfcGh5X2NvbW1vbihxbXApOwo+ICAJaWYgKHJldCA8IDApCj4gIAkJcmV0dXJu
IHJldDsKCltTZXZlcml0eTogSGlnaF0KV2FzIHRoaXMgY2hhbmdlIG1lYW50IGZvciBxbXBfdjhf
Y29uZmlndXJlX2RwX3BoeSgpIGluc3RlYWQgb2YKcW1wX3Y0X2NvbmZpZ3VyZV9kcF9waHkoKT8K
ClRoZSBjb21taXQgbWVzc2FnZSBzYXlzIHFtcF92OF9jb25maWd1cmVfZHBfcGh5KCkgaXMgdXBk
YXRlZCB0byBjYWxsCnFtcF9jb21ib19jb25maWd1cmVfZHBfcGh5X2NvbW1vbigpIGRpcmVjdGx5
LCBidXQgcW1wX3Y4X2NvbmZpZ3VyZV9kcF9waHkoKQpzdGlsbCBjYWxscyBxbXBfdjQ1Nl9jb25m
aWd1cmVfZHBfcGh5KCkuCgpCeXBhc3NpbmcgcW1wX3Y0NTZfY29uZmlndXJlX2RwX3BoeSgpIGhl
cmUgc2tpcHMgd3JpdGluZyAweDE5IHRvClFTRVJERVNfRFBfUEhZX0NGRyBhbmQgcG9sbGluZyBR
UEhZX0RQX1BIWV9TVEFUVVMgZm9yIEJJVCgwKSBhbmQgQklUKDEpIG9uCmFsbCB2NC92NS92NiBw
bGF0Zm9ybXMsIGxlYXZpbmcgVFggZHJpdmVyIGFuZCBiaWFzIHByb2dyYW1taW5nIGJlZm9yZSBs
aW5rCmNsb2NrIGVuYWJsZS4KCkF0IHRoZSBzYW1lIHRpbWUsIHFtcF92OF9jb25maWd1cmVfZHBf
cGh5KCkgY29udGludWVzIHJ1bm5pbmcgdGhhdAp2NC92NS92Ni1zcGVjaWZpYyB0YWlsIGluc3Rl
YWQgb2YgY2FsbGluZyBxbXBfY29tYm9fY29uZmlndXJlX2RwX3BoeV9jb21tb24oKS4KCi0tIApT
YXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEy
MTctZ2x5bXVyLXBoeS12My12OS0wLWQzNTYyNDYyZGZjMUBvc3MucXVhbGNvbW0uY29tP3BhcnQ9
NwoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5v
cmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5
Cg==
