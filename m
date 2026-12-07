Delivery-date: Mon, 07 Dec 2026 08:33:52 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaTEO-007Dlm-1J
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 08:33:52 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id DDDBC201F7C
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 08:33:51 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=3er6Ju+h;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=TYqaXknX;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796628832;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=dtqAi4Z7qIRmRcpT/+sv9i/3LdXi+LGPMJvetvAP/6E=;
	b=XLyCZ1lReSZ8vZ6uCq0iPOa//YtyUndpAa6NscGLHRgd3FqDqtq/AL7a+kQNW9k5lhZE/5
	asxIRFeOjh89lfNr6NZ7Mb/2iHzIGUCrYJp0m7vnQnn6cpNt3mt6I2eUKAeP8rf9NG4UqX
	hwWUMazuML5yHUV5RlKIQ+O+VtZ4iqqAEECIutuyMJf4lEjmJVx/mhuFCI0Hk50jWFwJqG
	zoNIfEdpBVv+TrCn9Of9a4ri5jf8mPj9/mnZjHRxgiy9bZNAQv6lrMljo0ocb2Ktdq+vjr
	13klHYgdLZXe8cKkNCNCh1yeRul8ROo5bQVtfVjvVLgojTu+P+UcxovfMOwMNw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796628832; a=rsa-sha256;
	cv=none;
	b=Y9Y0dsZbuWXWk+jN8zg/CYO2qNwSEqMzqWIzmASbc98U+4cZXGq9hxnPD8HdnaIcqwxVM0
	20Ck5LVfPOKgPTuXGB/Iun2ZHd/eQAUp5Df13Du0/L1rXyi01gOKZFcKZswhtXczdSec90
	dNtraKYGNYrSwJQEupg26FtiyKrnAYSJSyzBlprMNmqNv30ClQw47bbC35qqS2EiokW1F4
	7LFlLoQUZsQ6zJQLFlV1I5UVk3yfCrxhOxYFCVUnic7NJxabj657ZddDFp171t7LS/QVLr
	ubJe3XiuBI1P/S7CwyvahdDTkGEeVjMV6jMe5DqHkZBd54d9LcKnYGTCTbkjYA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=3er6Ju+h;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=TYqaXknX;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dtqAi4Z7qIRmRcpT/+sv9i/3LdXi+LGPMJvetvAP/6E=; b=3er6Ju+hnR1idZ
	nfMSbanFytfiDw6k6Iro8es9Iub97/U0J3Pb3MYhocj6H+IQvP6N4g35AJMRkuDRWs7vQLuWqQvZ8
	aVlDBr9v1FynL4F3vrZz2oYDLdkW+k33Q1oJivxeZs9z2dlJi+ZQ8buENh/sXZlPUiA4ToiUaiXrj
	3zZ1vnecgbPBUsHpWJ9qnkS9gsDEplrYSl99t5XhnGHwoS2POe5zqgOONSXw+Nz3pI+C/ctY9K1v/
	PwrksQHuoazmrYkIx4ebJMGYEQnYbylnMM/iEK+7t4GQONtQRj/rxeYlOMsxCBebJi+99xPvZbDOc
	OkumJchU6n09nPlCywsw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTDF-00000004oN7-30X6;
	Mon, 07 Dec 2026 07:32:41 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTDC-00000004oKE-0dSR
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 07:32:39 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so19802485e9.2
        for <barebox@lists.infradead.org>; Sun, 06 Dec 2026 23:32:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796628756; x=1797233556; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dtqAi4Z7qIRmRcpT/+sv9i/3LdXi+LGPMJvetvAP/6E=;
        b=TYqaXknXotHIa7l/KVQ13LiNDIRnREkNZ7SAm/GEMGaJ507rzvvQ42p91op/n6+U67
         kH7w4UTUKxKBb5jSRu9a9pTJSMEskCuyPuRKj5jBG8RgbIAzfPikMHG+Fu8Fb28GftIS
         ESR9BvNJfLHQl6JXYxsqeHLATNFEAiiMbA3h6u9G9WAcw8fXhFI6NhnM8VrXJ+xzZZhD
         VMEcx8ke6pR5YFSLcutbeRuAZ0NtfSsAhQSwh5xPPp7rIFT5WVAbNht07EFWMkUcNAS/
         H7hWleibN7Y8m5mWyld8iXJ6SXT28zODc8Ytdt9uGwyNINvwNbIDZCphL9UBuxVLGBtN
         Rsag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628756; x=1797233556;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dtqAi4Z7qIRmRcpT/+sv9i/3LdXi+LGPMJvetvAP/6E=;
        b=Tlvx7lKAXvQypdW5LoPPJedUAJpyCZIaxA6NzY7POwrclcyxRaQPSLYzIGsq91FTEu
         eQsT9paTMjpkup1KVhDJAX6YNBSpA2TRrXJF9M+wnJuSxW5IQ7d8LDDIDTrbx+IxpouD
         a3XsK0iO8mR589bSAYTEmwQTLFcra9xXi1/Wtra0VOTlYxhNw4Fp4P9QiTufZGRky100
         IFj6m5l16b7u7mKozosPOZsatZvFStg3rXLSL3IpMTxd4fVIZqHymhx6vH1HUHUbdw2H
         qMMK0zeF8r49+yE8M8TbXBXioGhyzAOSFBP2oCcOKaFTsoIToSsM+Lbkko/9cgVZw087
         5ApA==
X-Gm-Message-State: APuU4Z8Iy4czsSeyLizq8E7/X4KFXOm9LgHJ+5txJ+OLNJB1IBaLN/od
	hQ07MJ4SshDTynymb4E1lCSwZwSulVF9cv7NUy8vPpgj8SgmJ92AYvT1HPqXFdMu+Gc=
X-Gm-Gg: AZFdTZcKHdSHDtkwjpjNycIbqiP8eQLwpCRMR3ypaLmI1UNOWIb/n0uznh1rmNj+vr7
	3l/XhdDa5CggnbWdOIdo382Ui36GOgfTGldf0y9IEb3KStROTlQvQH6axHfhG3iUDxTXBukdkyu
	86Z9Bi6+bZ8ZctUELBSOAfPDXEmDnc6rolHVltd83QkPyxcS2jYqWxlvb9H6m4w8zPvCqPc4Fps
	aJfaE9K59R77BFC4ltC8wGhTR1/Hc0CE8DlVm0kcT/U6iLYQtWkTWtbZNkfJMXwSm5ks0mDw0li
	GmBirQEljpUzNAxiTaePOC6rVcprkLL41rGgX4iY9kwu/cDmFovi7pIOdwUbpiHWC5QA+ECVQvI
	gHhlFHD0YPIY5gNw4SnvruFRTbLpd8wYCmzR+/hcY9inUxrisoDNo3/jCeDKtS21otOzo69PgXt
	PCFKXp05Jiyfj45eRJdeJxG+wWuiDhmhles1n81M0J6SkcaxwHH9RiWtPbMZmqfBmBnX4onbvrV
	YXZo2EgA2TTfhYUdfOxrdyT6lNZej97CaonwzK/vVzTguv1mac4fRmDA6gcKp4jQq7rRNK97Sv/
	ci4IxAyRtBOaUIDIv/i1AEdhWT8xGy5QfMCI7wA=
X-Received: by 2002:a05:600c:8b10:b0:4a3:5a98:c279 with SMTP id 5b1f17b1804b1-4bbeb8bd9famr195815525e9.8.1796628755997;
        Sun, 06 Dec 2026 23:32:35 -0800 (PST)
Received: from shc.sknt.ru ([188.243.23.53])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm402947835e9.14.2026.12.06.23.32.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:32:35 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 1/3] commands: bfetch: don't print a NULL model
Date: Mon,  7 Dec 2026 10:32:26 +0300
Message-ID: <20261207073228.262515-2-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207073228.262515-1-eagle.alexander923@gmail.com>
References: <20261207073228.262515-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_233238_193995_8D08FD59 
X-CRM114-Status: UNSURE (   9.89  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  print_barebox_info() prints the "Model" line as "%s (%s)"
   whenever the root node has a compatible, even if global.model is unavailable.
    globalvar_get() returns NULL both when CONFIG_GLOBALVAR is disabled and when
    the model globalvar was never registered, so a build with CONFIG_CMD_BFETCH=y,
    CONFIG_GLOBALVAR=n and CONFIG_OFDEVICE=y hit [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 SPF_PASS               SPF: sender matches SPF record
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:329 listed in]
                             [list.dnswl.org]
 -0.0 DMARC_PASS             DMARC pass policy
X-BeenThere: barebox@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <barebox.lists.infradead.org>
List-Unsubscribe: <http://lists.infradead.org/mailman/options/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=unsubscribe>
List-Archive: <http://lists.infradead.org/pipermail/barebox/>
List-Post: <mailto:barebox@lists.infradead.org>
List-Help: <mailto:barebox-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=subscribe>
Sender: "barebox" <barebox-bounces@lists.infradead.org>
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
	RCPT_COUNT_TWO(0.00)[2];
	ARC_NA(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	TO_DN_SOME(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	MIME_TRACE(0.00)[0:+];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FORGED_SENDER_MAILLIST(0.00)[];
	RECEIVED_SPAMHAUS_PBL(0.00)[188.243.23.53:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	TAGGED_RCPT(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::329:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: DDDBC201F7C
X-Rspamd-Server: mx1
X-Stat-Signature: oubjrdxk8myg4zkho9j4f8m35zqq1yfb

print_barebox_info() prints the "Model" line as "%s (%s)" whenever the
root node has a compatible, even if global.model is unavailable.

globalvar_get() returns NULL both when CONFIG_GLOBALVAR is disabled and
when the model globalvar was never registered, so a build with
CONFIG_CMD_BFETCH=y, CONFIG_GLOBALVAR=n and CONFIG_OFDEVICE=y hits
-Werror=format-overflow= ("'%s' directive argument is null") and fails:

  commands/bfetch.c:58:19: error: '%s' directive argument is null

Print the compatible alone when there is no model, which keeps the
command useful without globalvars.

Fixes: 99285b2c3dfb ("commands: introduce bfetch command")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 commands/bfetch.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/commands/bfetch.c b/commands/bfetch.c
index e5f49bb174..81196e0926 100644
--- a/commands/bfetch.c
+++ b/commands/bfetch.c
@@ -230,8 +230,10 @@ static void print_barebox_info(unsigned *line)
 
 	model = globalvar_get("model");
 	of_property_read_string(of_get_root_node(), "compatible", &compat);
-	if (compat)
+	if (compat && model)
 		print_line("Model", "%s (%s)", model, compat);
+	else if (compat)
+		print_line("Model", "%s", compat);
 	else if (model)
 		print_line("Model", "%s", model);
 
-- 
2.54.0



