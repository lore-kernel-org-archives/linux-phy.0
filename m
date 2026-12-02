Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3374F606A31A
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 10:14:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PnJJ6PXX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kyrkUaij
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EKs053h3yzDRX5bDLtP7Qa4m7kyRb+oIurutgKDtNuo=; b=PnJJ6PXXL5K3s8S/VPtFDEekpA
	qdsKKDy1VThUUK27IusSekxWWFf6w7IkU5wZlG38iQ4Ij3gJLblIGQ4OcaL8CX/eUPiIS2wVv9eHz
	cPt5tT46Lru8LO6dmaLQ3cmYhLwgeUj48sBN8gpdqOhArJyeXOsZrK0PESZW9k0UBTTOQBkvsr9UE
	gUc+o581BcjXUgaJaq+0zMpjpS4bZB+JvOymD/5p4EPD3iPWoEjm9VMMsRltadYNA0zDYa6pRQRBx
	Q353Sqth7dkPzStQ6OehyZUFKLGUOmAsEjWEFnbCmXxp4DCzLIdnrqcemlynysxzqNpAgxTjqq442
	B8+rtVxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhMF-0000000B7Kl-3xci;
	Wed, 02 Dec 2026 10:14:39 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhME-0000000B7KE-0WeJ
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 10:14:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 94B2843DD4;
	Wed,  2 Dec 2026 10:14:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF4071F0089B;
	Wed,  2 Dec 2026 10:14:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796206477;
	bh=caF+LzFyhBeWUiE36cmLEJrGbQS/did+lxFG6LMivbg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kyrkUaijIgm/XVwWj1mzvPmaQYVy80p2FnD9Mj/Um8FcuYfZQ4eF2JFKHRQWu6YJu
	 Xgr7nLIguYpzfc7FmP5VwhtVxMwAxQWruBaJxev5gFe/Lbwcmazti3q906S3ShOn2z
	 TQr4hcBva7JdideFkk6IZnkZhLqqqa/S5D0jTahnKFA0ytb2lcUK0WYmSDjvGthB0k
	 wdk7cH83T6j4MJK3MpQXPHhbMU7K3oLnyc8c4PydrJY2y7pJVC5rc3Nnvhd9ur23Hg
	 WNM/JggL9ZkCJNA4nQl/cJJ4u5EWOAGg7tSkTrmXMk4UQ9dlSTZNgzEXh8VnRTtYBZ
	 GDGbapi5OJnZw==
Message-ID: <sashiko-outbox-245405@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 10/23] media: qcom: camss: vfe: Add support for VFE
 980
To: "Wenmeng Liu" <wenmeng.liu@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-10-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-10-a07210023c55@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 10:14:36 +0000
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
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gbWVkaWE6IHFjb206IGNhbXNz
OiBjYW1zcy12ZmUtOTgwLmMgZHVwbGljYXRlcyBjYW1zcy12ZmUtMTA4MC5jCi0tCgpjb21taXQg
ZTIwMjEzZGRlMzMwMzFkYTExMDAyODdkODJmMTU4OTA0ZjI4YzFkYQpBdXRob3I6IEhhbmd4aWFu
ZyBNYSA8aGFuZ3hpYW5nLm1hQG9zcy5xdWFsY29tbS5jb20+CgptZWRpYTogcWNvbTogY2Ftc3M6
IHZmZTogQWRkIHN1cHBvcnQgZm9yIFZGRSA5ODAKClRoaXMgY29tbWl0IGFkZHMgVkZFIDk4MCBo
YXJkd2FyZSBvcGVyYXRpb25zIGFuZCBhdHRhY2hlcyB0aGUgVkZFCnJlc291cmNlcyBmb3IgdGhl
IFNNODc1MCBTb0MuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL21lZGlhL3BsYXRmb3JtL3Fjb20v
Y2Ftc3MvY2Ftc3MtdmZlLTk4MC5jIGIvZHJpdmVycy9tZWRpYS9wbGF0Zm9ybS9xY29tL2NhbXNz
L2NhbXNzLXZmZS05ODAuYwo+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0Cj4gaW5kZXggMDAwMDAwMDAw
MDAwMC4uNDdmNmMxODE5MGFjZgo+IC0tLSAvZGV2L251bGwKPiArKysgYi9kcml2ZXJzL21lZGlh
L3BsYXRmb3JtL3Fjb20vY2Ftc3MvY2Ftc3MtdmZlLTk4MC5jCj4gQEAgLTAsMCArMSwyMTMgQEAK
PiArLy8gU1BEWC1MaWNlbnNlLUlkZW50aWZpZXI6IEdQTC0yLjAKPiArLyoKPiArICogY2Ftc3Mt
dmZlLTk4MC5jCj4gKyAqCj4gKyAqIFF1YWxjb21tIE1TTSBDYW1lcmEgU3Vic3lzdGVtIC0gVkZF
IChWaWRlbyBGcm9udCBFbmQpIE1vZHVsZSA5ODAKPiArICoKPiArICogQ29weXJpZ2h0IChjKSBR
dWFsY29tbSBUZWNobm9sb2dpZXMsIEluYy4gYW5kL29yIGl0cyBzdWJzaWRpYXJpZXMuCj4gKyAq
Lwo+ICsjaW5jbHVkZSA8bGludXgvaW50ZXJydXB0Lmg+Cj4gKyNpbmNsdWRlIDxsaW51eC9pby5o
Pgo+ICsjaW5jbHVkZSA8bGludXgvaW9wb2xsLmg+Cj4gKwo+ICsjaW5jbHVkZSAiY2Ftc3MuaCIK
PiArI2luY2x1ZGUgImNhbXNzLXZmZS5oIgo+ICsKPiArLyogVkZFLTk4MCBCdXMgUmVnaXN0ZXIg
QmFzZSBBZGRyZXNzZXMgKi8KPiArI2RlZmluZSBCVVNfUkVHX0JBU0UJCQkJKHZmZV9pc19saXRl
KHZmZSkgPyAweDIwMCA6IDB4ODAwKQoKW1NldmVyaXR5OiBMb3ddCkNvdWxkIFZGRSA5ODAgc2hh
cmUgZHJpdmVycy9tZWRpYS9wbGF0Zm9ybS9xY29tL2NhbXNzL2NhbXNzLXZmZS0xMDgwLmMKaW5z
dGVhZCBvZiBkdXBsaWNhdGluZyBpdCBpbnRvIGEgbmV3IGZpbGU/CgpFdmVyeSByZWdpc3RlciBv
ZmZzZXQsIGNsaWVudCBpbmRleCBtYWNybywgYW5kIGNhbGxiYWNrIGluIGNhbXNzLXZmZS05ODAu
YwppcyBpZGVudGljYWwgdG8gY2Ftc3MtdmZlLTEwODAuYyBleGNlcHQgZm9yIHRoZSBCVVNfUkVH
X0JBU0UgYWRkcmVzc2VzCigweDIwMCAvIDB4ODAwIGhlcmUgdnMgMHg4MDAgLyAweDEwMDAgaW4g
Y2Ftc3MtdmZlLTEwODAuYykuICBQYXJhbWV0ZXJpemluZwpCVVNfUkVHX0JBU0Ugb24gdmZlLT5j
YW1zcy0+cmVzLT52ZXJzaW9uLCB0aGUgc2FtZSB3YXkgY2Ftc3MtdmZlLWdlbjMuYwpzaGFyZXMg
YSBzaW5nbGUgaW1wbGVtZW50YXRpb24gYWNyb3NzIFZGRSBnZW5lcmF0aW9ucywgd291bGQgYXZv
aWQKbWFpbnRhaW5pbmcgdHdvIGNvcGllcyBvZiB0aGUgc2FtZSBjb2RlLgoKLS0gClNhc2hpa28g
QUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIwMi1hZGQt
c3VwcG9ydC1mb3ItY2Ftc3Mtb24tc204NzUwLXY4LTAtYTA3MjEwMDIzYzU1QG9zcy5xdWFsY29t
bS5jb20/cGFydD0xMAoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3Rz
LmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGlu
Zm8vbGludXgtcGh5Cg==
