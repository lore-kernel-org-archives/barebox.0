Delivery-date: Mon, 07 Dec 2026 11:26:50 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaVvm-007GQe-2k
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 11:26:50 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 4E912201898
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 11:26:50 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=NBmd6Iie;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="k6/9G6Ap";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796639210;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=l4HEuktxVzrdyKi/H8pzOlNBBQRYaT2cUGp+ZHIkRkU=;
	b=V4m20Pyhh1BBRiPjl8jBM3aZyZ7sgbaSIKX0EV3PwbyLeGE1kldQXaQc1sqtdRpr0o0yRa
	quCBTStrg2wfujvPYGrblNksXp4bRtfuDHKa7E0WcjJyr3eVxKWMxBqqX9cfGl7juddH87
	+3laND+zky+EbjbsuaQD6LN04tD4qNgG+unkQf21KQzVb7IpNO5yJj1+FW07FN4I35T5ay
	/uXhdGxHZYnp/Xp4mn+Gj0RO19tiEC40Cu6CYjuc0CnRImGzRrvDjeQ8Z3ThA5dRbvJu9j
	oXbLqBulZqcD6J9NB9jVZ8JnaLaIkQ2MFJmR2XUujBCbSyXiCkcOKxFSYMAJBw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796639210; a=rsa-sha256;
	cv=none;
	b=JopToJOf/ABw8j1GHa3ypPcoz1djZxkwZYcIfUwKHIuuYIOFCVSy3jlhg7utjQReUxzGv0
	ENQCwVI1t5uPOoajPlHPdKPt1k6aAnPryqBObRpiTaN9EsbqC2OARbXC43nrpTH/XdWiyI
	bj5RbfUkhrm19+f9PrIc2Y4UYloIS58O75uMPs4zZiR/Ur0yAwLUd/nj88O0N+1nzl5TXn
	ADKyHg9vGxIz87/RWWgmNrivysWuLtak3Wpwnek753eUlQ6SkwS3T2ZdNKybulLLKH8PFm
	3phLY0RNET44ecDqBrYSeXrMbzF1HyBTPFr6gfRwbKiE0K051RukjaI/WKXasg==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=NBmd6Iie;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="k6/9G6Ap";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=l4HEuktxVzrdyKi/H8pzOlNBBQRYaT2cUGp+ZHIkRkU=; b=NBmd6IieVp4uJ0PSHUyZO1pJZm
	ozuenFr0YZEwT37aIA6tMkTNwkQZk48DQ+PJ+aDLwA0cXP5MB6nnWYkG9HmOn9yGUtWUmIEeQeOdP
	YVrbTsE08mNGmQGBdEoJSlrUFhLdQANzDXfWnvh5Bc+eB7ihxO4DdREfEmnflNd95NWHnC5JtBP+p
	USKh51dQsBJdTA4OwjtlhsHRtNRn8zVI9LOtvW/D5WWS8ta3wIb2LdCplp95zC71IjcyrPXVj7Lzy
	L0tkHj03yH3HvNW17fZbI8osfff7HfN9AaG15cFK61QZk05sV0wsxH5xmUQPRcbpvF7RtauCgqkCx
	k0kM+6CA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVJ6-000000058oG-3yW9;
	Mon, 07 Dec 2026 09:46:52 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVJ4-000000058m2-0y4I
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 09:46:51 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so23963285e9.3
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 01:46:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796636808; x=1797241608; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l4HEuktxVzrdyKi/H8pzOlNBBQRYaT2cUGp+ZHIkRkU=;
        b=k6/9G6ApxXX3bbC620Y3XJbFxKQ+/J6DHRSV5DBxLRauHjVAn9H9/5PhFshmmwIGtY
         NtRAor+bIiP91f9BkGab/yQqek9NYJy7d0aZbNe/67gTY7auYzlUkqP8hANtIk6rq4Gv
         OcjRpPmrdIJ9nCFb0g+QUfw/1FJb5NOLM1jkkLrqqTz4XIRSHquL8C6qmSF8YoAemilN
         JfNH0Js01jOH2+/IC3AvCDFUummr4jODwG1syz4kZhZbLWrAbipxtby6jxfcp6FG9hCZ
         FfxofklbUv5zknuge7EWVw8e4/an++VSJuxuCAgiJDpWY4KNDY4sEXUqpojUEMChabqM
         xJXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796636808; x=1797241608;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l4HEuktxVzrdyKi/H8pzOlNBBQRYaT2cUGp+ZHIkRkU=;
        b=s7bv1ir2Hvcfr7T1FrY3WI+9KOwL4GE95Huh8Ih6gozEhA2XesDLomwwrM3tZqKzpN
         OBiuyZww6HDYiMV3tmZeMLJfxWvw5W1ypqC4udZExcfCoHsPYaj2uWBCV+Lwe140XayF
         EN+zHLBelYdBwSy64xXnr6OrQWnb1KCK9kPCPdbDQsBPMa039I2p5mN07j9ryoIbVuVJ
         W+6SHgYzcActBMvqmZv3yx0h7Bs+Ik+wm8i0yCNEYW2GRm747UTDaNftLF6tBw8Ze02n
         a/3CXkFE43+WWJwfG0sdYZT0aL/ibBUvzOyS8K0qoGCEPG+MivCyJWK6oY0ue2Ny6Jpq
         iP1A==
X-Gm-Message-State: APuU4Z/r26KUSaIjH1fLERJed5b56c9KICrJugm+DXEi5PHsAmDxgD4K
	SAqwADR+WitZMapKcyXVcOLiy12/GN2BKp4zYdm3i+qcZqHWutoK+z9mtY3SThr+s9w=
X-Gm-Gg: AZFdTZdj6alA7rKb9Z7zC29eXiRJV3ceRmYq1p2BkutH0f72wPhKjUcDDe5vyW2K5F8
	Wm8MPkO5RkLoCWpXhYl8YFcueAMDQNTUemPNOZbxZCaTPWnI79m1wJo7kNse/Hd7z6ruqCYrLLx
	lk/nogbUCA2TqIzqENPvjwdnpch3bJFD016KGwy+q2FRFp5Cmn9x8fVVUNhqhHsosbi5XMI9oeo
	L1FyEx7cyjWagFDdBtO54D4lf9PXMOcBznLhoBALHzT3IkaTkXmX/K74vLdr42nbtUxUo7LM04c
	NPGuICLha8DLQFeFStT/UE1N/m6aM/Sc9Fn8YiegTE/wxb6Qx8UGbL89Ihn5W5hPLc2eL0iR+8h
	sTlSRxMWVhqC9PA9aJmWxcqS+ygEIRpmFgn20EkLAnaZpN/+0ePMEv+sW/mlusrsaNGgO4rAvJJ
	x0aYH6vtuRMUHLyZqpmeXMoe6W6DNKvOEoJA7puOivGklLjF8hUhz8fuEK5FacISAK7vIZaWpq+
	hrdGyh5+iMo4fXVnImGjE8bjBiBO9hhrHAFmszRi255TaNG9nFi9CGjD0tUo4JRY5PxI0V/ayCz
	ij+36IOSORmWs5EJqmbJ79cm6FIfKTii3tseJWw=
X-Received: by 2002:a05:600c:3e14:b0:4bb:e7b4:31e8 with SMTP id 5b1f17b1804b1-4bbeb60259cmr191747815e9.0.1796636808347;
        Mon, 07 Dec 2026 01:46:48 -0800 (PST)
Received: from shc.sknt.ru ([188.243.23.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm28720899f8f.9.2026.12.07.01.46.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:46:47 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 1/2] lib: arith: return -1 for a failed evaluation
Date: Mon,  7 Dec 2026 12:46:39 +0300
Message-ID: <20261207094640.1467760-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.54.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_014650_293139_58C7D70D 
X-CRM114-Status: GOOD (  15.97  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  evaluate_string() keeps its result in a local variable that
    is assigned at the common ret label: err: errmsg = "arithmetic syntax error";
    err_with_custom_msg: result = -1; ret: result = numstack->val; 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:334 listed in]
                             [list.dnswl.org]
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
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
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	MIME_TRACE(0.00)[0:+];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::334:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 4E912201898
X-Rspamd-Server: mx1
X-Stat-Signature: 7zt1addkdkbjnbfeur73p1nqzq9cexay

evaluate_string() keeps its result in a local variable that is assigned at
the common ret label:

err:
    errmsg = "arithmetic syntax error";
err_with_custom_msg:
    result = -1;
ret:
    result = numstack->val;

The assignment of -1 is dead, because ret overwrites it unconditionally
with numstack->val.  A syntax error therefore returns whatever happens to
be on the top of the value stack instead of -1, and a caller cannot tell a
failed evaluation from a valid result.

Assign the value stack result on the two success paths instead, and let the
error paths fall through with the initialised -1.  While here, the
out-of-memory path returned directly without freeing a partially allocated
stack and without reporting the error; it now uses the same error message
variable and cleanup path as the rest, and the null expression case no
longer clobbers numstack->val, which is freed right after.

let is the only caller and it derives the shell status from the value with
!i, so a -1 would turn into a success status.  Have run_arith() report the
failure through its return value, make do_let() stop on the first
expression that cannot be evaluated, and initialise the result there to
keep static analysers quiet.  A successful evaluation keeps the existing
behaviour, so `let 0` still fails and `let 1` still succeeds.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 commands/let.c | 16 +++++++++-------
 lib/arith.c    | 13 +++++++------
 2 files changed, 16 insertions(+), 13 deletions(-)

diff --git a/commands/let.c b/commands/let.c
index d6762eb593..fcad7a3e17 100644
--- a/commands/let.c
+++ b/commands/let.c
@@ -17,25 +17,26 @@ static void setvar(const char *name, const char *val)
 	setenv(name, val); /* return value is always 0 */
 }
 
-static arith_t run_arith(const char *s)
+static int run_arith(const char *s, arith_t *result)
 {
 	arith_state_t math_state;
-	arith_t result;
 
 	math_state.lookupvar = getenv;
 	math_state.setvar    = setvar;
 	math_state.endofname = arith_endofname;
 
-	result = arith(&math_state, s);
-	if (math_state.errmsg)
+	*result = arith(&math_state, s);
+	if (math_state.errmsg) {
 		printf("let: %s\n", math_state.errmsg);
+		return -EINVAL;
+	}
 
-	return result;
+	return 0;
 }
 
 static int do_let(int argc, char *argv[])
 {
-	arith_t i;
+	arith_t i = 0;
 
 	argv++;
 	if (!*argv) {
@@ -44,7 +45,8 @@ static int do_let(int argc, char *argv[])
 	}
 
 	do {
-		i = run_arith(*argv);
+		if (run_arith(*argv, &i))
+			return COMMAND_ERROR;
 	} while (*++argv);
 
 	return !i;
diff --git a/lib/arith.c b/lib/arith.c
index 19c8f08ba8..7f1db4e9dd 100644
--- a/lib/arith.c
+++ b/lib/arith.c
@@ -543,11 +543,11 @@ static arith_t evaluate_string(arith_state_t *math_state, const char *expr)
 	/* Stack of operator tokens */
 	operator *const stack = xzalloc(expr_len * sizeof(stack[0]));
 	operator *stackptr = stack;
-	arith_t result;
+	arith_t result = -1;
 
 	if (numstack == NULL || stack == NULL) {
-		math_state->errmsg = "out of memory";
-		return -1;
+		errmsg = "out of memory";
+		goto ret;
 	}
 
 	/* Start with a left paren */
@@ -565,7 +565,7 @@ static arith_t evaluate_string(arith_state_t *math_state, const char *expr)
 		if (arithval == '\0') {
 			if (expr == start_expr) {
 				/* Null expression */
-				numstack->val = 0;
+				result = 0;
 				goto ret;
 			}
 
@@ -596,6 +596,9 @@ static arith_t evaluate_string(arith_state_t *math_state, const char *expr)
 				free(numstack->var);
 				numstack->var = NULL;
 			}
+			if (errmsg)
+				goto ret;
+			result = numstack->val;
 			goto ret;
 		}
 
@@ -747,9 +750,7 @@ next: ;
 err:
 	errmsg = "arithmetic syntax error";
 err_with_custom_msg:
-	result = -1;
 ret:
-	result = numstack->val;
 	free(stack);
 	free(numstack);
 	math_state->errmsg = errmsg;
-- 
2.56.1



