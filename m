Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B685F606A332
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 13:21:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4+v6Y+n1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mKAeZQO9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=a16nme35lVM1mtM0tiFxtLyGMwDJsSEFPD7i5mzwAb4=; b=4+v6Y+n11x2KyQG2ypg0bkGGo+
	b/4uGEhZEHaKS9gS4RS8m0G2RfbIkyFt93QgylZg7mD7Zzl+XnkTyj2Elo9xrFVMf1wrX4CWRaFU7
	k6Hrl9XxBHawhX7Ovy2VYYJiLp1S0isY9irP+Hmcbl1LR5h7TT0l10k4+d1/XdBQsCTc5s8GEjxpq
	dElEclK/9mFQGgKt/iGWflo3I6pVc9vb+qAGR/0z+ixsvMv2GTKo243qs9X9C5S1m9YMuD2dPcQC3
	V4DhjO1F55S1BTdCrriys8MEONbyRmbAv8pqJCvyC0ebYVVsM6iMxelq35DWGE8xkXxLSOAVqL8mC
	Zkbx0hKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXu8-00000002Ynh-229K;
	Fri, 18 Dec 2026 13:21:48 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXu5-00000002Ymg-1I4P
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 13:21:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B8F4C4227B;
	Fri, 18 Dec 2026 13:21:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46F7B1F000DB;
	Fri, 18 Dec 2026 13:21:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797600104;
	bh=clz2OrSqHskxZ9MgqKj4XIj1+QXTSC6CkuvVhMuUrDs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mKAeZQO9u8jxivv0Hr6NMjC7DZjAwFbZEy7zyYroC8C7/zrkcJRVTZvepkoRR9ye5
	 meVWrKAQ5FJKuHmM09lYH4Oss9vrjv9FTN5QHXCkTETm7PoFk/OQm5PDlTFVSsxqiw
	 cpSBSBK6wDr1Vj+C2s/EE2IFAmCazSygNbfxlR5Zf90Sd24wmqs9126je1RdKYHHCo
	 Cv3jB+j6rAZTyT+kTTcpiiGWJBvX34UewIwwnqT/DMp5Um8ggodP9+lr78IlmpiLwn
	 FCptCAoegGNdFVqxBpHyYFIGBmXJRDQAAKGSGv8Xcs7BCYEFExLCiMVzWD0iUvpZM8
	 VzMBKCr3GpBGQ==
Message-ID: <sashiko-outbox-277762@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 03/10] dt-bindings: display/msm: qcom,sm8650-dpu: Add
 Qualcomm Nord Soc
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261218-nord-drv-dt-v7-3-4c8863a69d98@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
 <20261218-nord-drv-dt-v7-3-4c8863a69d98@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 13:21:43 +0000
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
X-Spam-Status: No, score=-5.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHQtYmluZGluZ3M6IGRpc3Bs
YXkvbXNtOiBpbmFjY3VyYXRlIFNNODc1MCBEUFUgaW50ZXJmYWNlIGRlbHRhCiAgaW4gY29tbWl0
IGxvZwotLQoKY29tbWl0IGJjZTM3MzUwMmI0ZmRjNzhlZDUwOGUyMDI5Yzc4YjEyNTA3YzBlNjcK
QXV0aG9yOiBOYWJpZ2UgQWFsYSA8bmFiaWdlLmFhbGFAb3NzLnF1YWxjb21tLmNvbT4KCmR0LWJp
bmRpbmdzOiBkaXNwbGF5L21zbTogcWNvbSxzbTg2NTAtZHB1OiBBZGQgUXVhbGNvbW0gTm9yZCBT
b2MKClRoaXMgY29tbWl0IGFkZHMgdGhlIHFjb20sbm9yZC1kcHUgY29tcGF0aWJsZSBzdHJpbmcg
dG8gdGhlIFNNODY1MCBEUFUKZGV2aWNldHJlZSBiaW5kaW5nLgoKPiBBZGQgRFBVICh2MTIuMSkg
Zm9yIFF1YWxjb21tIE5vcmQgU29DIHdoaWNoIGhhcyBub3RpY2VhYmxlCj4gZGlmZmVyZW5jZXMg
YWdhaW5zdCBTTTg3NTAgKHYxMi4wKToKPiAgLSBBZGRlZCBhZGRpdGlvbmFsIERTUFAgYmxvY2tz
Cj4gIC0gQWRkZWQgSU5URl82LUlOVEZfMTAgYW5kIHJlbW92ZWQgSU5URl8xLElOVEZfMiBhbmQg
SU5URl81Cj4gIC0gQWRkZWQgb25lIG1vcmUgRFAKCltTZXZlcml0eTogTG93XQpJcyB0aGUgU004
NzUwIGludGVyZmFjZSBjb21wYXJpc29uIGFjY3VyYXRlPwoKc204NzUwX2ludGZbXSBpbiBkcml2
ZXJzL2dwdS9kcm0vbXNtL2Rpc3AvZHB1MS9jYXRhbG9nL2RwdV8xMl8wX3NtODc1MC5oCm9ubHkg
ZGVmaW5lcyBJTlRGXzAgdGhyb3VnaCBJTlRGXzMsIHNvIFNNODc1MCBkb2VzIG5vdCBoYXZlIElO
VEZfNSB0bwpyZW1vdmUuICBSZWxhdGl2ZSB0byBTTTg3NTAsIHRoZSBOb3JkIERQVSBjYXRhbG9n
IChub3JkX2ludGZbXSkgYWRkcwpJTlRGXzQgYXMgd2VsbCBhcyBJTlRGXzYtSU5URl8xMCwgYW5k
IHJlbW92ZXMgb25seSBJTlRGXzEgYW5kIElOVEZfMi4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDC
tyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTgtbm9yZC1kcnYtZHQtdjct
MC00Yzg4NjNhNjlkOThAb3NzLnF1YWxjb21tLmNvbT9wYXJ0PTMKCi0tIApsaW51eC1waHkgbWFp
bGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5m
cmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
