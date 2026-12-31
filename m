Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7DF3606A69E
	for <linux-phy@archiver.kernel.org>; Thu, 31 Dec 2026 15:31:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2k13HZQj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ayfY0XWi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SXtiw9aRkt/o9FwXs0okWVj8PCz8+Z2Gry4FCmr9Zqg=; b=2k13HZQjoy54gPjfua9V5VuDwk
	YW7Txt5RB2BeeF6DVRJdTy2hJPUYoBoGQZnDZuVUnc7Tj7P3rpSTpOFUdZy8lHpfQHM7FKSZYKd+k
	HezDlyAGpE1ZyzQ1c66KOx8bP2AB/IejhGdLAJO9WWKo5IXAYcFnSY5clVW0PEycJVusT1sj9ZW1A
	SZyOXsHkOgS6a7GFpshbVZFtV2XDd+troavtUIlBgYDJPYNboroayLQOAxbWnJKpKxTCF4rokeplx
	Met4CTRSo2StqTGadx7vvgs2hpwKhKix2wtYt+R7Fvgv9vZRIwnVuKJP8OtDwsAFDe4/1zn4wnk5W
	CAAUg5zA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjI7b-00000000FnM-25Bq;
	Thu, 31 Dec 2026 15:31:19 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjI7a-00000000Fn8-17f2
	for linux-phy@lists.infradead.org;
	Thu, 31 Dec 2026 15:31:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5826061264;
	Thu, 31 Dec 2026 15:31:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 846921F000C4;
	Thu, 31 Dec 2026 15:31:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798731077;
	bh=aOrPMth2lISk2+Pe5m0uSWX2LQ7N5v7F/crFWaPmfSE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ayfY0XWilRLczfRBxCebzP4XELmJ+hJIHt/gu4TyIPyfJEHWdbWJnCmcURtSKDhM4
	 MLsgV++96OydoIledOsjfSxdlQSk1GHf3ljCJkp/0xls47XI51FquoSL/xAeANCThf
	 ELw3kuMgVg+D9nfovPOL21Nb6LQp7Jg3r1SLmBL4MhPWIZsWe4tfe6lwEqPXXBPJLA
	 BbLg6NNx0kAAEOT4lH/oSoDMAHXOjpPsMpWQ01bmDHtuiZgZj0tdc2wHMhbZEY27zI
	 23tSD0nJ1HKAwI0ReYX1HTsOIXAoTeZ3BXJbmb5kAmNUpPT/2Ke0df3QJFsQ34Db6F
	 iumX12bN40TAQ==
Message-ID: <sashiko-outbox-294067@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/7] ARM: dts: qcom: msm8974: attach the CX power
 domain to the GCC
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-phy@lists.infradead.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261231-msm8974-usb-hsic-v3-5-d48dbdedb45d@oss.qualcomm.com>
References: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
 <20261231-msm8974-usb-hsic-v3-5-d48dbdedb45d@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 15:31:14 +0000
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0hpZ2hdIEFSTTogZHRzOiBxY29tOiBt
c204OTc0OiBWRERDWCBwaW5uZWQgb24gYW5kIHN1c3BlbmRfbm9pcnEKICBTTUQtUlBNIHRpbWVv
dXQKLS0KCmNvbW1pdCA4MzM2MWM5NWQyNGNhYmI2Mjg2YTc1MzJjMDYzZGUxYjU0NGM2NjFmCkF1
dGhvcjogRG1pdHJ5IEJhcnlzaGtvdiA8ZG1pdHJ5LmJhcnlzaGtvdkBvc3MucXVhbGNvbW0uY29t
PgoKQVJNOiBkdHM6IHFjb206IG1zbTg5NzQ6IGF0dGFjaCB0aGUgQ1ggcG93ZXIgZG9tYWluIHRv
IHRoZSBHQ0MKClRoaXMgY29tbWl0IGFkZHMgdGhlIE1TTTg5NzRfVkREQ1ggUlBNIHBvd2VyIGRv
bWFpbiB0byB0aGUgR0NDIGRldmljZQpub2RlIGluIHFjb20tbXNtODk3NC5kdHNpLgoKPiBkaWZm
IC0tZ2l0IGEvYXJjaC9hcm0vYm9vdC9kdHMvcWNvbS9xY29tLW1zbTg5NzQuZHRzaSBiL2FyY2gv
YXJtL2Jvb3QvZHRzL3Fjb20vcWNvbS1tc204OTc0LmR0c2kKPiBpbmRleCA3NWVmMDJmMmE2NzU2
Li5jNzg1NGFlMGYyZjk5IDEwMDY0NAo+IC0tLSBhL2FyY2gvYXJtL2Jvb3QvZHRzL3Fjb20vcWNv
bS1tc204OTc0LmR0c2kKPiArKysgYi9hcmNoL2FybS9ib290L2R0cy9xY29tL3Fjb20tbXNtODk3
NC5kdHNpCj4gQEAgLTEyMDEsNiArMTIwMSw3IEBAIGdjYzogY2xvY2stY29udHJvbGxlckBmYzQw
MDAwMCB7Cj4gIAkJCSNyZXNldC1jZWxscyA9IDwxPjsKPiAgCQkJI3Bvd2VyLWRvbWFpbi1jZWxs
cyA9IDwxPjsKPiAgCQkJcmVnID0gPDB4ZmM0MDAwMDAgMHg0MDAwPjsKPiArCQkJcG93ZXItZG9t
YWlucyA9IDwmcnBtcGQgTVNNODk3NF9WRERDWD47Cj4gIAo+ICAJCQljbG9ja3MgPSA8JnJwbWNj
IFJQTV9TTURfWE9fQ0xLX1NSQz4sCj4gIAkJCQkgPCZzbGVlcF9jbGs+OwoKW1NldmVyaXR5OiBI
aWdoXQpEb2VzIGF0dGFjaGluZyBNU004OTc0X1ZERENYIHRvIGdjYyBwaW4gdGhlIHBvd2VyIGRv
bWFpbiBvbiBhbmQgY2F1c2UgYQo1LXNlY29uZCBTTUQtUlBNIHRpbWVvdXQgZHVyaW5nIHN5c3Rl
bSBzdXNwZW5kPwoKcGxhdGZvcm1fcHJvYmUoKSBhdHRhY2hlcyBnY2MgdG8gTVNNODk3NF9WRERD
WCBhbmQgcG93ZXJzIGl0IG9uLCBidXQKZ2NjX21zbTg5NzRfZGVzYyBpbiBkcml2ZXJzL2Nsay9x
Y29tL2djYy1tc204OTc0LmMgb21pdHMgLnVzZV9ycG0gPSB0cnVlLgpXaXRob3V0IHJ1bnRpbWUg
UE0gZW5hYmxlZCBpbiBxY29tX2NjX3JlYWxseV9wcm9iZSgpLApwbV9ydW50aW1lX3N1c3BlbmRl
ZCgpIHN0YXlzIGZhbHNlIGFuZCBnZW5wZF9wb3dlcl9vZmYoKSBwaW5zIFZERENYIG9uLgoKRHVy
aW5nIHN5c3RlbSBzdXNwZW5kLCBnZW5wZF9zdXNwZW5kX25vaXJxKCkgLT4gZ2VucGRfZmluaXNo
X3N1c3BlbmQoKSAtPgpnZW5wZF9zeW5jX3Bvd2VyX29mZigpIHRoZW4gdHJpZXMgdG8gcG93ZXIg
b2ZmIE1TTTg5NzRfVkREQ1ggdmlhCnFjb21fcnBtX3NtZF93cml0ZSgpIGFmdGVyIHN1c3BlbmRf
ZGV2aWNlX2lycXMoKSBoYXMgZGlzYWJsZWQKcWNvbV9zbWRfZWRnZV9pbnRyIChyZXF1ZXN0ZWQg
d2l0aG91dCBJUlFGX05PX1NVU1BFTkQpLgoKcWNvbV9ycG1fc21kX3dyaXRlKCkgYmxvY2tzIGZv
ciA1IHNlY29uZHMgYW5kIHJldHVybnMgLUVUSU1FRE9VVCwgbGVhdmluZwpWRERDWCBvZmYgaW4g
dGhlIFJQTSB3aGlsZSBMaW51eCBzdGlsbCBjb25zaWRlcnMgaXQgb24gYW5kIHNraXBzIHBvd2Vy
aW5nCml0IGJhY2sgb24gYXQgcmVzdW1lLiAgV2hlbiBJUlFzIHJlc3VtZSwgdGhlIGxhdGUgcmVw
bHkgYWxzbyBjb21wbGV0ZXMKcnBtLT5hY2sgd2l0aCBubyB3YWl0ZXIgYW5kIGRlc3luY2hyb25p
emVzIHRoZSBuZXh0IFNNRC1SUE0gcmVxdWVzdC4KClNldHRpbmcgLnVzZV9ycG0gPSB0cnVlIGlu
IGdjY19tc204OTc0X2Rlc2Mgd291bGQgYWxsb3cgZ2NjIHRvIHJ1bnRpbWUKc3VzcGVuZCBzbyBN
U004OTc0X1ZERENYIGlzIG5vdCBwaW5uZWQgb24gaW50byBzdXNwZW5kX25vaXJxLgoKLS0gClNh
c2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIz
MS1tc204OTc0LXVzYi1oc2ljLXYzLTAtZDQ4ZGJkZWRiNDVkQG9zcy5xdWFsY29tbS5jb20/cGFy
dD01CgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFk
Lm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1w
aHkK
